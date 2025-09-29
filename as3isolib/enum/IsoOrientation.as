package as3isolib.enum
{
   public class IsoOrientation
   {
      public static const X:String = "x";
      
      public static const Y:String = "y";
      
      public static const Z:String = "z";
      
      public static const XY:String = "xy";
      
      public static const XZ:String = "xz";
      
      public static const XYZ:String = "xyz";
      
      public static const NONE:String = "none";
      
      public static const UNDEFINED:String = "undefined";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         X = "x";
         if(!_loc1_)
         {
            Y = "y";
            if(!_loc1_)
            {
               Z = "z";
               if(_loc2_ || _loc1_)
               {
               }
            }
            §§goto(addr88);
         }
         XY = "xy";
         if(_loc2_)
         {
            XZ = "xz";
            if(_loc2_ || _loc2_)
            {
            }
            addr75:
            XYZ = "xyz";
            if(_loc2_)
            {
            }
            §§goto(addr88);
         }
         NONE = "none";
         if(_loc2_)
         {
            UNDEFINED = "undefined";
         }
         §§goto(addr88);
      }
      
      public static const YZ:String = "yz";
      
      if(_loc2_ || _loc1_)
      {
         §§goto(addr75);
      }
      addr88:
      
      public function IsoOrientation()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
   }
}

