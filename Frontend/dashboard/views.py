# Create your views here.
from django.shortcuts import render
from companies.models import *

def home(request):
    context = {
        "total_companies": DimCompany.objects.count(),
        "total_documents": Documents.objects.count(),
        "total_profit": FactProfitLoss.objects.count(),
        "total_balance": FactBalanceSheet.objects.count(),
        "total_cashflow": FactCashFlow.objects.count(),
    }

    return render(request, "dashboard/home.html", context)

from django.shortcuts import render
from companies.models import *

def home(request):
    context = {
        "total_companies": DimCompany.objects.count(),
        "total_documents": Documents.objects.count(),
        "total_profit": FactProfitLoss.objects.count(),
        "total_balance": FactBalanceSheet.objects.count(),
        "total_cashflow": FactCashFlow.objects.count(),

        "companies": DimCompany.objects.all()[:10],
    }

    return render(request, "dashboard/home.html", context)