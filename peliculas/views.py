from django.shortcuts import render
from .models import Pelicula

def lista_peliculas(request):
    peliculas = Pelicula.objects.all()
    return render(request, 'peliculas/lista.html', {'peliculas': peliculas})
