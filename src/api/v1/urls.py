from api.v1.views import UserView, GroupView
from rest_framework import routers

api_router = routers.DefaultRouter()
api_router.register(r"users", UserView)
api_router.register(r"groups", GroupView)
