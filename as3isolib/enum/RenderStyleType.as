package as3isolib.enum
{
   public class RenderStyleType
   {
      public static const WIREFRAME:String = "wireframe";
      
      public static const SOLID:String = "solid";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         WIREFRAME = "wireframe";
         if(!(_loc1_ && _loc1_))
         {
            SOLID = "solid";
            if(_loc2_)
            {
            }
         }
         §§goto(addr48);
      }
      
      public static const SHADED:String = "shaded";
      
      if(_loc2_ || _loc1_)
      {
         §§goto(addr48);
      }
      addr48:
      
      public static const NONE:String = "none";
      
      public function RenderStyleType()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
   }
}

