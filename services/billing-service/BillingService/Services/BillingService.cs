using System.Collections.Generic;
using System;
using BillingService.Models;

namespace BillingService.Services
{
    [System.ServiceModel.ServiceContract]
    public interface IBillingService
    {
        [System.ServiceModel.OperationContract]
        Invoice CreateInvoice(string studentId, decimal amount);
        
        [System.ServiceModel.OperationContract]
        List<Invoice> GetStudentInvoices(string studentId);
        
        [System.ServiceModel.OperationContract]
        Payment? ProcessPayment(int invoiceId, decimal amount);
    }

    public class BillingServiceImpl : IBillingService
    {
        private static List<Invoice> invoices = new List<Invoice>();
        private static List<Payment> payments = new List<Payment>();
        private static int invoiceCounter = 1;
        private static int paymentCounter = 1;

        public Invoice CreateInvoice(string studentId, decimal amount)
        {
            var invoice = new Invoice
            {
                Id = invoiceCounter++,
                StudentId = studentId,
                Amount = amount,
                DueDate = DateTime.Now.AddDays(30),
                IsPaid = false,
                CreatedAt = DateTime.Now
            };
            invoices.Add(invoice);
            return invoice;
        }

        public List<Invoice> GetStudentInvoices(string studentId)
        {
            return invoices.FindAll(i => i.StudentId == studentId);
        }

        public Payment? ProcessPayment(int invoiceId, decimal amount)
        {
            var invoice = invoices.Find(i => i.Id == invoiceId);
            if (invoice == null) return null;

            invoice.IsPaid = true;
            var payment = new Payment
            {
                Id = paymentCounter++,
                InvoiceId = invoiceId,
                Amount = amount,
                PaymentDate = DateTime.Now,
                PaymentMethod = "Carte"
            };
            payments.Add(payment);
            return payment;
        }
    }
}
