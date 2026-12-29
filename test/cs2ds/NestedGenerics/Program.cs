using AssemblyToXml;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Xml.Linq;

namespace NestedGenerics
{
    /// <summary>Generic outer class.</summary>
    public class Outer<T>
    {
        /// <summary>Captures T without declaring another parameter.</summary>
        public class Entry
        {
            /// <summary>Entry value.</summary>
            public T Value { get; set; }
        }

        /// <summary>Declares only U.</summary>
        public class Row<U>
        {
            /// <summary>Uses parameters from both types and the method.</summary>
            public void Read<V>(T key, U value, V context)
            {
            }

            /// <summary>Nested three levels deep.</summary>
            public class Cell<W>
            {
            }
        }

        /// <summary>Uses a constructed nested type as a parameter.</summary>
        public void Add(Row<int> row)
        {
        }

        /// <summary>Retains the enclosing type argument in an array.</summary>
        public void AddRange(Entry[] entries)
        {
        }

        /// <summary>Retains nested arguments through array and collection layers.</summary>
        public void AddGroups(List<Entry>[][] groups)
        {
        }

        /// <summary>Each type owns one argument.</summary>
        public void Set(Row<int>.Cell<string> cell)
        {
        }

        /// <summary>Uses a nested type declared in another assembly.</summary>
        public void Load(Dictionary<string, T>.KeyCollection keys)
        {
        }
    }

    internal static class Program
    {
        // Run with dotnet run --project test/cs2ds/NestedGenerics
        private static int Main()
        {
            string path = typeof(Outer<>).Assembly.Location;
            var assembly = new AssemblyElement(path, new[] { path });
            var signatures = assembly.Types.SelectMany(type =>
                type.Members.Select(member => member.Signature).Append(type.Signature));

            // cs2ds looks up each summary by the exact ID emitted by the C# compiler.
            var expected = XDocument.Load(Path.ChangeExtension(path, ".xml"))
                .Descendants("member").Select(member => member.Attribute("name").Value).ToArray();
            if (expected.Length == 0)
                throw new InvalidOperationException("No XML documentation was generated.");

            string[] missing = expected.Except(signatures).ToArray();
            if (missing.Length > 0)
            {
                foreach (string id in missing)
                    Console.Error.WriteLine("No matching signature for " + id);
                return 1;
            }

            Console.WriteLine("Matched all {0} XML documentation IDs.", expected.Length);
            return 0;
        }
    }
}
