package net.bigpoint.util
{
   public class StringUtil
   {
      public function StringUtil()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public static function makeDate(param1:Number) : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 < 60 * 60)
            {
            }
         }
         return "blas";
      }
      
      public static function ucfirst(param1:String) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = "";
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr83);
         }
         addr83:
         §§push(_loc2_);
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(param1);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(0);
               if(!_loc4_)
               {
                  §§push(§§pop() + §§pop().charAt(§§pop()).toUpperCase());
                  if(_loc3_)
                  {
                     _loc2_ = §§pop();
                     if(_loc3_)
                     {
                        addr81:
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           §§push(param1);
                        }
                        _loc2_ = §§pop();
                     }
                  }
               }
               addr69:
               §§push(§§pop() + §§pop().substr(§§pop(),param1.length));
               if(_loc3_ || Boolean(_loc2_))
               {
                  §§goto(addr81);
               }
            }
            §§goto(addr69);
            §§push(1);
         }
         _loc2_;
         return §§pop();
      }
      
      public static function stripHTML(param1:String) : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(param1);
            if(_loc2_ || _loc2_)
            {
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(param1);
                  }
               }
            }
            return §§pop().replace(/<.*?>/g,"");
         }
         return "";
      }
      
      public static function replaceInString(param1:String, param2:String, param3:String) : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:* = "";
         var _loc5_:int = 0;
         while(_loc5_ < param1.length)
         {
            §§push(param1);
            if(_loc7_ || Boolean(param3))
            {
               if(§§pop().charAt(_loc5_) != param2)
               {
                  §§push(_loc4_);
                  if(!_loc6_)
                  {
                     addr68:
                     §§push(§§pop() + param1.charAt(_loc5_));
                     if(!(_loc6_ && Boolean(param3)))
                     {
                        _loc4_ = §§pop();
                        if(_loc7_ || Boolean(param1))
                        {
                           §§goto(addr95);
                        }
                        break;
                     }
                  }
                  return §§pop();
               }
               if(_loc7_)
               {
                  §§push(_loc4_);
                  if(_loc6_)
                  {
                  }
                  addr56:
                  _loc4_ = §§pop();
                  if(!(_loc7_ || StringUtil))
                  {
                     continue;
                  }
               }
               §§goto(addr95);
            }
            §§push(param3);
            if(!(_loc6_ && Boolean(param3)))
            {
               §§push(§§pop() + §§pop());
               if(_loc7_)
               {
                  §§goto(addr56);
               }
               else
               {
                  §§goto(addr68);
               }
               continue;
               §§goto(addr103);
            }
            §§goto(addr68);
         }
         addr103:
         _loc4_;
      }
   }
}

