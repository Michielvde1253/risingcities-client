package as3isolib.graphics
{
   import flash.display.Graphics;
   
   public class SolidColorFill implements IFill
   {
      private static var _IDCount:uint = 0;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _IDCount = 0;
      }
      
      public const UID:uint;
      
      protected var setID:String;
      
      public var color:uint;
      
      public var alpha:Number;
      
      public function SolidColorFill(param1:uint, param2:Number)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_)
         {
            §§push(this);
            var _loc3_:*;
            §§push(Number((_loc3_ = §§findproperty(_IDCount))._IDCount));
            if(_loc5_ || Boolean(this))
            {
               §§push(§§pop());
               if(!_loc6_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc4_:* = §§pop();
               if(_loc5_)
               {
                  _loc3_._IDCount = _loc4_;
               }
            }
            §§pop().UID = §§pop();
            if(!_loc6_)
            {
               super();
               if(!_loc6_)
               {
                  this.color = param1;
                  if(_loc6_ && _loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
         }
         this.alpha = param2;
         addr74:
      }
      
      public function get id() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.setID);
            if(!(_loc1_ && _loc1_))
            {
               §§push(§§pop() == null);
               if(_loc2_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        §§pop();
                        if(_loc2_)
                        {
                           §§push(this.setID);
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           addr93:
                           return §§pop();
                           addr87:
                        }
                     }
                  }
               }
               addr71:
               if(!§§pop())
               {
                  §§push(this.setID);
                  if(_loc2_)
                  {
                     §§push(§§pop());
                  }
               }
               §§goto(addr93);
            }
            §§goto(addr71);
            §§push(§§pop() == "");
         }
         §§push("SolidColorFill");
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(§§pop() + this.UID.toString());
         }
         §§push(§§pop());
         if(_loc2_)
         {
            §§goto(addr87);
         }
         §§goto(addr93);
      }
      
      public function set id(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.setID = param1;
         }
      }
      
      public function begin(param1:Graphics) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            param1.beginFill(this.color,this.alpha);
         }
      }
      
      public function end(param1:Graphics) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            param1.endFill();
         }
      }
      
      public function clone() : IFill
      {
         return new SolidColorFill(this.color,this.alpha);
      }
   }
}

