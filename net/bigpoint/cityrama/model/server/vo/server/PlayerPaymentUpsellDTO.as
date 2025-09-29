package net.bigpoint.cityrama.model.server.vo.server
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   
   public class PlayerPaymentUpsellDTO
   {
      private var _id:Number;
      
      private var _type:String;
      
      private var _startTime:Number;
      
      private var _duration:Number;
      
      public function PlayerPaymentUpsellDTO(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super();
            if(!(_loc3_ && Boolean(this)))
            {
               this._id = param1.id;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr65);
            }
            §§goto(addr55);
         }
         this._type = param1.c;
         if(!_loc3_)
         {
            addr55:
            this._startTime = param1.st;
            if(_loc2_)
            {
               addr61:
               this._duration = param1.d;
            }
            addr65:
            return;
         }
         §§goto(addr61);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get startTime() : Number
      {
         return this._startTime;
      }
      
      public function get duration() : Number
      {
         return this._duration;
      }
      
      public function get discount() : Number
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this.type;
         if(_loc2_)
         {
            §§push(ServerTagConstants.PAYMENT_UPSELL);
            if(!_loc3_)
            {
               §§push(_loc1_);
               if(!_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(0);
                        if(_loc3_ && _loc3_)
                        {
                           addr148:
                        }
                     }
                     §§goto(addr153);
                  }
                  else
                  {
                     §§push(ServerTagConstants.PAYMENT_REACTIVATION);
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr124:
                     §§push(_loc1_);
                     if(_loc2_)
                     {
                        addr127:
                        if(§§pop() === §§pop())
                        {
                           if(_loc2_)
                           {
                              addr137:
                              §§push(2);
                              if(!_loc3_)
                              {
                                 addr140:
                              }
                           }
                           §§goto(addr153);
                        }
                        else
                        {
                           addr143:
                           §§push(ServerTagConstants.PAYMENT_NEW_NON_PAY);
                           §§push(_loc1_);
                        }
                     }
                  }
                  §§goto(addr145);
               }
               if(§§pop() === §§pop())
               {
                  addr145:
                  §§push(3);
                  if(_loc2_)
                  {
                     §§goto(addr148);
                  }
                  §§goto(addr153);
               }
               else
               {
                  §§push(4);
               }
               §§goto(addr153);
            }
            §§push(_loc1_);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc2_ || _loc3_))
                  {
                     §§goto(addr137);
                  }
               }
               else
               {
                  §§push(ServerTagConstants.PAYMENT_NON_PAY);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr124);
                  }
                  §§goto(addr143);
               }
               §§goto(addr153);
            }
            §§goto(addr127);
         }
         §§push(1);
         if(!(_loc2_ || Boolean(this)))
         {
            §§goto(addr140);
         }
         addr153:
         if(!_loc3_)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(0.2);
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
                  break;
               case 1:
                  §§push(0.3);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     return §§pop();
                  }
                  break;
               case 2:
               case 3:
                  return 0.6;
               default:
                  return 0;
            }
            return §§pop();
         }
         return §§pop();
      }
   }
}

