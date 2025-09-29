package org.puremvc.as3.patterns.observer
{
   import org.puremvc.as3.interfaces.*;
   
   public class Notification implements INotification
   {
      private var body:Object;
      
      private var name:String;
      
      private var type:String;
      
      public function Notification(param1:String, param2:Object = null, param3:String = null)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(this)))
         {
            super();
            if(_loc4_)
            {
               this.name = param1;
               if(!(_loc5_ && Boolean(param3)))
               {
                  this.body = param2;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         this.type = param3;
         addr49:
      }
      
      public function setBody(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.body = param1;
         }
      }
      
      public function getName() : String
      {
         return name;
      }
      
      public function toString() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push("Notification Name: ");
         if(!(_loc2_ && _loc1_))
         {
            §§push(§§pop() + getName());
         }
         var _loc1_:* = §§pop();
         if(_loc3_ || Boolean(_loc1_))
         {
            addr132:
            §§push(_loc1_);
            if(!_loc2_)
            {
               §§push("\nBody:");
               if(!(_loc2_ && _loc3_))
               {
                  if(body == null)
                  {
                     addr103:
                     if(_loc3_ || Boolean(this))
                     {
                        addr118:
                        §§push("null");
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(§§pop());
                        }
                        §§push(§§pop() + §§pop());
                     }
                     §§push(type);
                     if(!_loc2_)
                     {
                        if(§§pop() == null)
                        {
                           if(!_loc2_)
                           {
                              addr117:
                              §§goto(addr118);
                              §§push("null");
                           }
                        }
                        else
                        {
                           §§push(type);
                        }
                     }
                     §§goto(addr118);
                     §§push(§§pop());
                  }
                  else
                  {
                     §§push(body.toString());
                  }
                  §§push(§§pop() + §§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(§§pop() + §§pop());
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           _loc1_ = §§pop();
                           if(_loc2_)
                           {
                           }
                           §§goto(addr134);
                        }
                     }
                     §§goto(addr124);
                  }
                  §§goto(addr117);
               }
               addr124:
               §§push(§§pop());
               if(_loc3_ || _loc3_)
               {
               }
               addr134:
               return _loc1_;
               §§push(§§pop() + §§pop());
            }
            _loc1_ = §§pop();
            §§goto(addr134);
         }
         §§push(_loc1_);
         if(!_loc2_)
         {
            §§push("\nType:");
            if(!_loc2_)
            {
               §§goto(addr103);
            }
            §§goto(addr117);
         }
         §§goto(addr132);
      }
      
      public function getType() : String
      {
         return type;
      }
      
      public function setType(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.type = param1;
         }
      }
      
      public function getBody() : Object
      {
         return body;
      }
   }
}

