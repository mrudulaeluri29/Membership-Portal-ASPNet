using System;
using System.ServiceModel;

namespace Assignment5_MrudulaEluri
{
    public class MrudulaService : IMrudulaService
    {
        public string HelloService(string name)
        {
            return "Hello " + name + "! This is Mrudula’s WebStrar Service.";
        }
    }
}
