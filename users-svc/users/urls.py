from django.contrib import admin
from django.http import JsonResponse
from django.urls import include, path

urlpatterns = [
    path('health', lambda request: JsonResponse({"status": "ok"})),
    path('admin/', admin.site.urls),
    path('api/auth/' , include('users_app.urls')),
    path('', include('django_prometheus.urls')),
]
