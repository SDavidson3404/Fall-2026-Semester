namespace ah
{
    internal class Program
    {
        static void Main(string[] args)
        {
            // Writes to Console "Enter a Number: "
            Console.WriteLine("Enter a Number: ");
            // Gets the answer from the user
            string EntNum = Console.ReadLine();
            // Attempt to turn string into integer
            if (int.TryParse(EntNum, out int Val))
                // if value is a multiple of 2
                if (Val % 2 == 0)
                    // Write that it is even
                    Console.WriteLine("Even");
                // Otherwise
                else
                    // Write that it is odd
                    Console.WriteLine("Odd");
            //Otherwise
            else
                //Write that it is not a number.
                Console.WriteLine("NOT A NUM");

        }
    }
}
