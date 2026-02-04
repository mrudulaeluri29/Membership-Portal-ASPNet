using System;
using System.ServiceModel;

namespace Assignment5_MrudulaEluri
{
    [ServiceContract]
    public interface IMrudulaService
    {
        [OperationContract]
        string HelloService(string name);
    }
}
