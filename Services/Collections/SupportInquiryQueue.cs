using System;
using System.Collections.Generic;
using System.Linq;
using MedicineAssistAI.Models.Clinical;

namespace MedicineAssistAI.Services.Collections
{
    /// <summary>
    /// Demonstrates the Queue (FIFO) Collection data structure in C#
    /// for processing incoming patient support inquiries in order.
    /// </summary>
    public class SupportInquiryQueue
    {
        // Encapsulated Queue collection
        private readonly Queue<ContactInquiryEntity> _inquiryQueue;
        private readonly object _lockObject = new object();

        public int Count
        {
            get
            {
                lock (_lockObject)
                {
                    return _inquiryQueue.Count;
                }
            }
        }

        public SupportInquiryQueue()
        {
            _inquiryQueue = new Queue<ContactInquiryEntity>();
        }

        /// <summary>
        /// Enqueues an inquiry into the processing pipeline (FIFO).
        /// </summary>
        public void EnqueueInquiry(ContactInquiryEntity inquiry)
        {
            if (inquiry == null) throw new ArgumentNullException("inquiry");

            lock (_lockObject)
            {
                _inquiryQueue.Enqueue(inquiry);
            }
        }

        /// <summary>
        /// Dequeues the next oldest pending inquiry for support staff to review.
        /// </summary>
        public ContactInquiryEntity DequeueNext()
        {
            lock (_lockObject)
            {
                if (_inquiryQueue.Count > 0)
                {
                    return _inquiryQueue.Dequeue();
                }
                return null;
            }
        }

        /// <summary>
        /// Peeks at the next inquiry without removing it from the queue.
        /// </summary>
        public ContactInquiryEntity PeekNext()
        {
            lock (_lockObject)
            {
                if (_inquiryQueue.Count > 0)
                {
                    return _inquiryQueue.Peek();
                }
                return null;
            }
        }

        /// <summary>
        /// Returns all pending inquiries as a List.
        /// Demonstrates converting Queue to List.
        /// </summary>
        public List<ContactInquiryEntity> ToList()
        {
            lock (_lockObject)
            {
                return _inquiryQueue.ToList();
            }
        }
    }
}
