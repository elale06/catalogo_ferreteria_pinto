from django.test import SimpleTestCase, TestCase
from django.urls import resolve, reverse
from django.core.exceptions import PermissionDenied
from django.test import RequestFactory
from django.template import engines
from types import SimpleNamespace

from .models import Precios, Volumen
from .permissions import IsSuperuserOnly
from .views import RoleBasedLoginView
from PrincipalApp.admin import admin_site


class CrudAuthenticationTests(SimpleTestCase):
	def test_management_routes_redirect_anonymous_users_to_login(self):
		protected_paths = (
			'/categorias/acceso/',
			'/categorias/productos/',
			'/categorias/productos/crear/',
			'/categorias/productos/123/actualizar/',
			'/categorias/productos/123/eliminar/',
		)

		for path in protected_paths:
			with self.subTest(path=path):
				response = self.client.get(path)
				self.assertEqual(response.status_code, 302)
				self.assertTrue(response.url.startswith('/categorias/login/?next='))

	def test_api_rejects_anonymous_writes(self):
		response = self.client.post(
			'/api/productos/',
			data={'id': 123, 'nombre': 'Producto de prueba', 'categoria': 'Prueba', 'stock': 1},
			content_type='application/json',
		)

		self.assertEqual(response.status_code, 403)

	def test_login_page_is_available(self):
		response = self.client.get(reverse('categorias:login'))
		self.assertEqual(response.status_code, 200)

	def test_staff_cannot_open_crud_routes(self):
		request = RequestFactory().get('/categorias/acceso/')
		request.user = SimpleNamespace(is_authenticated=True, is_superuser=False)
		view = resolve('/categorias/acceso/').func

		with self.assertRaises(PermissionDenied):
			view(request)

	def test_staff_cannot_open_user_creation(self):
		request = RequestFactory().get('/categorias/usuarios/crear/')
		request.user = SimpleNamespace(is_authenticated=True, is_superuser=False)
		view = resolve('/categorias/usuarios/crear/').func

		with self.assertRaises(PermissionDenied):
			view(request)

	def test_only_superusers_can_access_api(self):
		permission = IsSuperuserOnly()
		staff_user = SimpleNamespace(is_authenticated=True, is_superuser=False)
		anonymous_user = SimpleNamespace(is_authenticated=False, is_superuser=False)
		admin_user = SimpleNamespace(is_authenticated=True, is_superuser=True)

		for user in (staff_user, anonymous_user):
			with self.subTest(user=user):
				request = SimpleNamespace(method='GET', user=user)
				self.assertFalse(permission.has_permission(request, None))

		for method in ('GET', 'POST', 'PATCH', 'DELETE'):
			with self.subTest(method=method):
				request = SimpleNamespace(method=method, user=admin_user)
				self.assertTrue(permission.has_permission(request, None))

	def test_only_admin_can_access_django_backoffice(self):
		staff_request = SimpleNamespace(user=SimpleNamespace(is_active=True, is_superuser=False))
		admin_request = SimpleNamespace(user=SimpleNamespace(is_active=True, is_superuser=True))

		self.assertFalse(admin_site.has_permission(staff_request))
		self.assertTrue(admin_site.has_permission(admin_request))

	def test_admin_can_write_to_api(self):
		permission = IsSuperuserOnly()
		admin_user = SimpleNamespace(is_authenticated=True, is_superuser=True)
		request = SimpleNamespace(method='POST', user=admin_user)

		self.assertTrue(permission.has_permission(request, None))

	def test_login_redirects_staff_home_and_admin_to_management(self):
		view = RoleBasedLoginView()
		view.request = SimpleNamespace(user=SimpleNamespace(is_superuser=False))
		self.assertEqual(view.get_success_url(), '/')

		view.request = SimpleNamespace(user=SimpleNamespace(is_superuser=True))
		self.assertEqual(view.get_success_url(), '/categorias/acceso/')

	def test_navigation_shows_the_icon_for_each_role(self):
		template = engines['django'].from_string(
			"{% include 'nav_principal.html' %}"
		)
		request = SimpleNamespace(path='/')
		for user, icon in (
			(SimpleNamespace(is_authenticated=True, is_staff=True, is_superuser=False, get_username=lambda: 'staff'), 'staff.png'),
			(SimpleNamespace(is_authenticated=True, is_staff=True, is_superuser=True, get_username=lambda: 'admin'), 'admin.png'),
		):
			with self.subTest(icon=icon):
				rendered = template.render({'user': user, 'request': request})
				self.assertIn(f'iconos_usuarios/{icon}', rendered)


class ProductUpdateTests(TestCase):
	def setUp(self):
		from django.contrib.auth import get_user_model

		self.admin = get_user_model().objects.create_superuser(
			username='admin',
			password='test-password',
			email='admin@example.com',
		)
		self.client.force_login(self.admin)
		self.producto = Volumen.objects.create(
			id=21,
			nombre='Taladro anterior',
			categoria='Herramientas',
			stock=69,
		)
		Precios.objects.create(volumen=self.producto, precio=47990, moneda='CLP')

	def test_api_root_requires_superuser(self):
		self.assertEqual(self.client.get('/api/').status_code, 200)

		staff = self.admin.__class__.objects.create_user(
			username='staff',
			password='test-password',
			is_staff=True,
		)
		self.client.force_login(staff)
		self.assertEqual(self.client.get('/api/').status_code, 403)
		self.assertEqual(self.client.get('/api/productos/').status_code, 403)

	def test_changing_product_code_updates_existing_product_and_price(self):
		response = self.client.post(
			reverse('categorias:actualizar', args=[self.producto.pk]),
			{
				'id': 500,
				'nombre': 'Taladro actualizado',
				'categoria': 'Herramientas',
				'stock': 67,
				'precio': 52990,
				'moneda': 'CLP',
				'observacion': '',
			},
		)

		self.assertRedirects(response, reverse('categorias:acceso'))
		self.assertFalse(Volumen.objects.filter(pk=21).exists())
		self.assertEqual(Volumen.objects.count(), 1)
		producto_actualizado = Volumen.objects.get(pk=500)
		self.assertEqual(producto_actualizado.nombre, 'Taladro actualizado')
		self.assertEqual(producto_actualizado.stock, 67)
		self.assertEqual(producto_actualizado.precio.precio, 52990)

	def test_changing_product_code_to_an_existing_code_is_rejected(self):
		Volumen.objects.create(id=500, nombre='Otro producto', categoria='Otra', stock=1)

		response = self.client.post(
			reverse('categorias:actualizar', args=[self.producto.pk]),
			{
				'id': 500,
				'nombre': 'Taladro actualizado',
				'categoria': 'Herramientas',
				'stock': 67,
				'precio': 52990,
				'moneda': 'CLP',
				'observacion': '',
			},
		)

		self.assertEqual(response.status_code, 200)
		self.assertTrue(Volumen.objects.filter(pk=21, nombre='Taladro anterior').exists())
		self.assertTrue(Volumen.objects.filter(pk=500, nombre='Otro producto').exists())
		self.assertEqual(Volumen.objects.count(), 2)
