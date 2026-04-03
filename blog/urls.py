from django.urls import path
from .views import home_view, post_detail_view, about_view

urlpatterns = [
    path('', home_view, name='home'),
    path('post/<int:pk>/', post_detail_view, name='post_detail'),
    path('about/', about_view, name='about'),
]