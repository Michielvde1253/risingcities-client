package net.bigpoint.cityrama.model.mastery
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   
   public class MasteryBonusTraitGroupVo
   {
      private static const HARVEST:String = "HARVEST";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         HARVEST = "HARVEST";
         if(_loc2_ && _loc1_)
         {
         }
         §§goto(addr37);
      }
      
      private static const BALANCE:String = "BALANCE";
      
      if(!_loc2_)
      {
         §§goto(addr37);
      }
      addr37:
      
      private static const TIMER:String = "TIMER";
      
      private var _bonusCollection:Vector.<MasteryBonusVo>;
      
      private var _tag:String;
      
      public function MasteryBonusTraitGroupVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!_loc2_)
            {
               this._bonusCollection = new Vector.<MasteryBonusVo>();
            }
         }
      }
      
      public function get bonusCollection() : Vector.<MasteryBonusVo>
      {
         return this._bonusCollection;
      }
      
      public function set bonusCollection(param1:Vector.<MasteryBonusVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._bonusCollection = param1;
            if(!_loc3_)
            {
               §§push(this.collectionContains(ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY));
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(!(_loc3_ && _loc3_))
                     {
                        if(!§§pop())
                        {
                           if(_loc2_)
                           {
                              §§pop();
                              if(!_loc3_)
                              {
                                 §§push(this.collectionContains(ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY));
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(§§pop());
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                 }
                                 addr115:
                                 §§push(§§pop());
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr82:
                              this._tag = HARVEST;
                              if(!_loc3_)
                              {
                                 addr87:
                              }
                           }
                           addr94:
                           §§push(§§pop());
                           if(_loc2_ || _loc3_)
                           {
                           }
                           §§goto(addr115);
                        }
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                              §§goto(addr82);
                           }
                           §§goto(addr87);
                        }
                        else
                        {
                           §§push(this.collectionContains(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY));
                           if(_loc2_)
                           {
                              §§goto(addr94);
                           }
                           §§goto(addr115);
                        }
                     }
                     addr103:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(_loc2_)
                           {
                              §§push(this.collectionContains(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY));
                              if(_loc2_)
                              {
                                 §§goto(addr115);
                              }
                           }
                           addr133:
                           this._tag = BALANCE;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr103);
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr133);
                  }
               }
               else
               {
                  §§goto(addr115);
                  §§push(this.collectionContains(ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY));
               }
            }
            this._tag = TIMER;
         }
      }
      
      public function get value() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(this._bonusCollection.length > 0)
            {
               if(!(_loc1_ && _loc2_))
               {
                  return this._bonusCollection[0].value;
               }
            }
         }
         return 0;
      }
      
      public function get locaId() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this._tag;
         if(_loc2_ || _loc2_)
         {
            §§push(HARVEST);
            if(!_loc3_)
            {
               §§push(_loc1_);
               if(_loc2_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(BALANCE);
                     if(_loc2_)
                     {
                        §§push(_loc1_);
                        if(_loc2_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                              }
                           }
                           else
                           {
                              §§push(TIMER);
                           }
                           addr110:
                           §§push(2);
                           if(_loc2_ || Boolean(_loc1_))
                           {
                              addr118:
                           }
                        }
                     }
                  }
                  §§goto(addr123);
               }
               §§goto(addr109);
            }
            addr109:
            if(§§pop() === §§pop())
            {
               §§goto(addr110);
            }
            else
            {
               §§push(3);
            }
            addr123:
            switch(§§pop())
            {
               case 0:
                  §§push("rent");
                  if(_loc2_)
                  {
                     return §§pop();
                  }
                  §§goto(addr47);
                  break;
               case 1:
                  §§push("balance");
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     return §§pop();
                  }
                  break;
               case 2:
                  §§push("cycle");
                  if(_loc2_ || _loc2_)
                  {
                     addr47:
                     return §§pop();
                  }
                  break;
               default:
                  §§push("");
            }
            return §§pop();
            §§push(_loc1_);
         }
         §§push(1);
         if(_loc3_)
         {
            §§goto(addr118);
         }
         §§goto(addr123);
      }
      
      public function get gfxId() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this._tag;
         if(_loc2_)
         {
            §§push(HARVEST);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(_loc1_);
               if(!(_loc3_ && _loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                           addr123:
                        }
                     }
                  }
                  else
                  {
                     §§push(BALANCE);
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr118:
                     if(§§pop() !== _loc1_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr128);
               }
               addr98:
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(1);
                     if(_loc3_ && _loc3_)
                     {
                        §§goto(addr123);
                     }
                  }
                  §§goto(addr128);
               }
               else
               {
                  §§goto(addr118);
                  §§push(TIMER);
               }
            }
            §§push(_loc1_);
            if(!_loc3_)
            {
               §§goto(addr98);
            }
            §§goto(addr118);
         }
         §§push(2);
         if(_loc2_)
         {
            §§goto(addr123);
         }
         addr128:
         switch(§§pop())
         {
            case 0:
               §§push("trait_resources");
               if(!_loc3_)
               {
                  return §§pop();
               }
               break;
            case 1:
               §§push("trait_energy_mood");
               if(_loc2_)
               {
                  return §§pop();
               }
               break;
            case 2:
               §§push("trait_time");
               if(_loc2_ || _loc2_)
               {
                  return §§pop();
               }
               break;
            default:
               §§push("");
         }
         return §§pop();
      }
      
      private function collectionContains(param1:String) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:MasteryBonusVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._bonusCollection;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_ && Boolean(_loc3_))
               {
                  break;
               }
               if(_loc2_.tag == param1)
               {
                  if(!_loc5_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         return true;
      }
   }
}

