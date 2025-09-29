package net.bigpoint.cityrama.model.field.fieldInfoLayer.vo
{
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   
   public class ImprovementIconComponentVo
   {
      private const STATE_EMPTY:String = "empty";
      
      private const STATE_LOCKED:String = "locked";
      
      private const STATE_COMMON:String = "common";
      
      private const STATE_RARE:String = "rare";
      
      private const STATE_EPIC:String = "epic";
      
      private const STATE_LEGENDARY:String = "legendary";
      
      private const STATE_EXPIRED:String = "Expired";
      
      private var _listOfImprovements:Vector.<ImprovementVo>;
      
      private var _numFreeSlots:int;
      
      private var _enabled:Boolean;
      
      private var _currentTimeStamp:Number;
      
      public function ImprovementIconComponentVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               this._enabled = false;
            }
         }
      }
      
      public function get getIcon1() : String
      {
         return this.getIconSlotState(1);
      }
      
      public function get getIcon2() : String
      {
         return this.getIconSlotState(2);
      }
      
      public function get getIcon3() : String
      {
         return this.getIconSlotState(3);
      }
      
      public function set listOfImprovements(param1:Vector.<ImprovementVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._listOfImprovements = param1;
         }
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._enabled = param1;
         }
      }
      
      private function getIconSlotState(param1:int) : String
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:* = 0;
         var _loc2_:* = -1;
         var _loc3_:int = 0;
         while(true)
         {
            §§push(_loc3_);
            if(_loc7_)
            {
               if(§§pop() >= this._listOfImprovements.length)
               {
                  if(_loc7_)
                  {
                     addr68:
                     §§push(_loc2_);
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        break;
                     }
                     addr229:
                     _loc6_ = §§pop();
                     if(_loc8_)
                     {
                     }
                     addr243:
                     §§push(this.STATE_EMPTY);
                     if(!_loc8_)
                     {
                        return §§pop();
                     }
                  }
                  addr232:
                  addr233:
                  addr234:
                  if(param1 - 1 < _loc6_)
                  {
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        §§goto(addr243);
                     }
                  }
                  §§push(this.STATE_LOCKED);
               }
               else
               {
                  if(this._listOfImprovements[_loc3_].currentSlotId == param1)
                  {
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§push(_loc3_);
                        if(_loc7_ || Boolean(this))
                        {
                           §§push(§§pop());
                           if(!_loc8_)
                           {
                              _loc2_ = §§pop();
                              if(_loc7_)
                              {
                                 §§goto(addr68);
                              }
                              §§goto(addr232);
                           }
                           §§goto(addr229);
                        }
                        §§goto(addr233);
                     }
                     addr150:
                     §§push(this.STATE_EXPIRED);
                     if(!(_loc8_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop());
                        if(_loc8_)
                        {
                        }
                        §§goto(addr186);
                     }
                  }
                  else
                  {
                     _loc3_++;
                     if(!_loc8_)
                     {
                        continue;
                     }
                     addr85:
                     §§push(this._listOfImprovements[_loc2_].config.lifetime == -1);
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        §§push(!§§pop());
                        if(_loc7_ || Boolean(_loc3_))
                        {
                        }
                        addr124:
                        §§pop();
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           §§push(this._currentTimeStamp);
                           if(!(_loc8_ && Boolean(this)))
                           {
                              addr147:
                              if(§§pop() > this._listOfImprovements[_loc2_].expirationTime)
                              {
                                 if(!_loc8_)
                                 {
                                    §§goto(addr150);
                                 }
                              }
                              else
                              {
                                 §§push("");
                              }
                           }
                        }
                        §§goto(addr232);
                     }
                     if(§§pop())
                     {
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§goto(addr124);
                        }
                     }
                     §§goto(addr147);
                  }
                  §§push(§§pop());
                  if(!_loc8_)
                  {
                     _loc4_ = §§pop();
                     §§push(this.getStateIdentifier(this._listOfImprovements[_loc2_].config.quality));
                     if(!_loc8_)
                     {
                        §§push(§§pop());
                        if(_loc7_ || Boolean(param1))
                        {
                           addr186:
                           §§push(§§pop());
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              _loc5_ = §§pop();
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 addr202:
                                 §§push(_loc4_);
                              }
                           }
                           return §§pop() + §§pop();
                        }
                     }
                  }
                  §§goto(addr202);
               }
               return §§pop();
            }
            break;
         }
         if(§§pop() != -1)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               §§goto(addr85);
            }
            §§goto(addr150);
         }
         else
         {
            §§push(this._listOfImprovements.length + this._numFreeSlots);
            if(_loc7_ || Boolean(this))
            {
               §§goto(addr68);
            }
         }
         §§goto(addr232);
      }
      
      private function getStateIdentifier(param1:String) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(param1);
         loop0:
         while(true)
         {
            var _loc2_:* = §§pop();
            if(!(_loc4_ && _loc3_))
            {
               §§push(ServerImprovementConstants.QUALITY_COMMON);
               if(!_loc4_)
               {
                  §§push(_loc2_);
                  if(!_loc4_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_ || _loc2_)
                        {
                           §§push(0);
                           if(_loc4_)
                           {
                              addr170:
                           }
                        }
                        else
                        {
                           addr128:
                           §§push(1);
                           if(_loc4_)
                           {
                              addr157:
                           }
                        }
                     }
                     else
                     {
                        §§push(ServerImprovementConstants.QUALITY_RARE);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                           }
                           addr139:
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(2);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr157);
                                 }
                              }
                           }
                           else
                           {
                              addr160:
                              if(ServerImprovementConstants.QUALITY_LEGENDARY !== _loc2_)
                              {
                                 §§push(4);
                              }
                           }
                        }
                     }
                     §§goto(addr175);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§goto(addr128);
                     }
                     §§goto(addr175);
                  }
                  else
                  {
                     §§push(ServerImprovementConstants.QUALITY_EPIC);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr160);
                  }
               }
               §§push(_loc2_);
               if(_loc3_)
               {
                  §§goto(addr139);
               }
               §§goto(addr160);
            }
            §§push(3);
            if(_loc3_ || _loc2_)
            {
               §§goto(addr170);
            }
            addr175:
            switch(§§pop())
            {
               case 0:
                  §§push(this.STATE_COMMON);
                  if(!_loc4_)
                  {
                     return §§pop();
                  }
                  break;
               case 1:
                  §§push(this.STATE_RARE);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     return §§pop();
                  }
                  break loop0;
               case 2:
                  §§push(this.STATE_EPIC);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     break loop0;
                  }
                  continue;
               case 3:
                  §§push(this.STATE_LEGENDARY);
                  if(!(_loc4_ && _loc3_))
                  {
                     break;
                  }
                  continue;
               default:
                  return "";
            }
            return §§pop();
         }
         return §§pop();
      }
      
      public function set numFreeSlots(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._numFreeSlots = param1;
         }
      }
      
      public function set currentTimeStamp(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._currentTimeStamp = param1;
         }
      }
   }
}

