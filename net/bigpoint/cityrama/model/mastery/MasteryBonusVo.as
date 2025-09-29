package net.bigpoint.cityrama.model.mastery
{
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   
   public class MasteryBonusVo
   {
      public static const clientTags:Vector.<String>;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         clientTags = new <String>[ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY,ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY,ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY,ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY,ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY,ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY];
      }
      
      private var _valueXP:Number;
      
      private var _valueCC:Number;
      
      private var _valuePP:Number;
      
      private var _valueEP:Number;
      
      private var _valueEnergy:Number;
      
      private var _valueMood:Number;
      
      private var _valueTimer:Number;
      
      private var _tag:String;
      
      private var _baseResource:String;
      
      private var _needResource:String;
      
      public function MasteryBonusVo(param1:Vector.<ConfigOutputDTO>, param2:String, param3:String)
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc4_:ConfigOutputDTO = null;
         var _loc5_:* = null;
         if(_loc10_ || Boolean(this))
         {
            super();
            if(_loc10_ || Boolean(param2))
            {
               this._valueXP = 0;
               if(_loc10_)
               {
               }
               §§goto(addr94);
            }
            this._valueCC = 0;
            if(_loc10_)
            {
               this._valuePP = 0;
               if(!(_loc9_ && Boolean(this)))
               {
                  this._valueEP = 0;
                  if(_loc9_ && Boolean(this))
                  {
                  }
                  addr86:
                  this._baseResource = param2;
                  if(_loc10_)
                  {
                     addr91:
                     this._needResource = param3;
                  }
               }
               §§goto(addr94);
            }
            this._valueEnergy = 0;
            if(_loc10_)
            {
               this._valueMood = 0;
               if(_loc9_ && Boolean(param2))
               {
               }
            }
            addr94:
            for each(_loc4_ in param1)
            {
               §§push(_loc4_.type);
               if(!(_loc9_ && Boolean(param2)))
               {
                  §§push(ServerOutputConstants.TAG);
                  if(!_loc9_)
                  {
                     addr185:
                     if(§§pop() == §§pop())
                     {
                        if(_loc10_)
                        {
                           §§push(_loc4_.tagConfig.tagName);
                           if(_loc10_)
                           {
                              §§push(§§pop());
                              if(_loc9_ && Boolean(this))
                              {
                              }
                           }
                           _loc5_ = §§pop();
                           if(_loc9_ && Boolean(param3))
                           {
                           }
                           addr251:
                           continue;
                        }
                        if(MasteryBonusVo.clientTags.indexOf(_loc5_) != -1)
                        {
                           if(!(_loc9_ && Boolean(this)))
                           {
                              this._tag = _loc5_;
                              if(_loc9_ && Boolean(this))
                              {
                              }
                              addr243:
                              continue;
                           }
                           §§goto(addr251);
                        }
                        else
                        {
                           §§push(_loc5_);
                           if(_loc10_ || Boolean(param3))
                           {
                           }
                        }
                        addr194:
                        §§push(ServerOutputConstants.RESOURCE);
                     }
                     §§push(_loc4_.type);
                     if(!(_loc9_ && Boolean(param3)))
                     {
                        §§goto(addr194);
                     }
                     addr270:
                     var _loc8_:* = §§pop();
                     if(_loc10_)
                     {
                        §§push(ServerResConst.RESOURCE_EXPERIENCE);
                        if(_loc10_)
                        {
                           §§push(_loc8_);
                           if(_loc10_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc9_)
                                 {
                                    §§push(0);
                                    if(!_loc10_)
                                    {
                                       addr396:
                                    }
                                 }
                                 else
                                 {
                                    addr417:
                                    §§push(6);
                                    if(!(_loc9_ && Boolean(this)))
                                    {
                                       addr425:
                                    }
                                    else
                                    {
                                       addr445:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                 if(_loc9_)
                                 {
                                 }
                                 addr329:
                                 §§push(_loc8_);
                                 if(_loc10_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc9_)
                                       {
                                          addr335:
                                          §§push(3);
                                          if(_loc9_ && Boolean(param2))
                                          {
                                             §§goto(addr396);
                                          }
                                          else
                                          {
                                             addr343:
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr417);
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                                       if(!(_loc9_ && Boolean(param3)))
                                       {
                                          addr353:
                                          §§push(_loc8_);
                                          if(_loc10_ || Boolean(param1))
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(!_loc10_)
                                                {
                                                   addr388:
                                                   §§push(5);
                                                   if(!(_loc9_ && Boolean(param2)))
                                                   {
                                                      §§goto(addr396);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr425);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                                if(_loc9_ && Boolean(this))
                                                {
                                                }
                                                addr401:
                                                §§push(_loc8_);
                                                if(_loc10_ || Boolean(param3))
                                                {
                                                   addr409:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc10_ || Boolean(this))
                                                      {
                                                         §§goto(addr417);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr435:
                                                      §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                                      §§push(_loc8_);
                                                   }
                                                   §§push(7);
                                                   if(!(_loc9_ && Boolean(param3)))
                                                   {
                                                      §§goto(addr445);
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       §§push(_loc8_);
                                       if(_loc9_)
                                       {
                                       }
                                       §§goto(addr409);
                                    }
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc10_)
                                    {
                                       §§goto(addr388);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                    if(_loc10_)
                                    {
                                       §§goto(addr401);
                                    }
                                    §§goto(addr435);
                                 }
                                 §§goto(addr409);
                              }
                              addr450:
                              switch(§§pop())
                              {
                                 case 0:
                                    this._valueXP = _loc4_.outputAmount;
                                    if(!_loc10_)
                                    {
                                       break;
                                    }
                                    addr212:
                                    continue;
                                 case 1:
                                    this._valueCC = _loc4_.outputAmount;
                                    if(!_loc9_)
                                    {
                                       addr227:
                                    }
                                    else
                                    {
                                       addr264:
                                    }
                                    continue;
                                 case 2:
                                    this._valueEP = _loc4_.outputAmount;
                                    if(_loc9_)
                                    {
                                       break;
                                    }
                                    continue;
                                 case 3:
                                    this._valuePP = _loc4_.outputAmount;
                                    if(!_loc10_)
                                    {
                                       break;
                                    }
                                    §§goto(addr243);
                                    break;
                                 case 4:
                                 case 5:
                                    this._valueEnergy = _loc4_.outputAmount;
                                    if(_loc10_)
                                    {
                                       break;
                                    }
                                    §§goto(addr264);
                                    break;
                                 case 6:
                                 case 7:
                                    this._valueMood = _loc4_.outputAmount;
                                    if(!(_loc9_ && Boolean(param2)))
                                    {
                                       §§goto(addr264);
                                       break;
                                    }
                                    continue;
                                 default:
                                    continue;
                              }
                              §§goto(addr251);
                           }
                           if(§§pop() === §§pop())
                           {
                              §§goto(addr409);
                           }
                           else
                           {
                              §§push(8);
                           }
                           §§goto(addr450);
                        }
                        §§push(_loc8_);
                        if(_loc10_ || Boolean(param2))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc9_)
                              {
                                 §§push(1);
                                 if(_loc9_)
                                 {
                                    §§goto(addr445);
                                 }
                              }
                              else
                              {
                                 §§goto(addr335);
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                              if(!_loc9_)
                              {
                                 §§push(_loc8_);
                                 if(_loc10_)
                                 {
                                 }
                                 §§goto(addr409);
                              }
                              §§goto(addr353);
                           }
                           §§goto(addr450);
                        }
                        if(§§pop() === §§pop())
                        {
                           if(!_loc9_)
                           {
                              §§push(2);
                              if(_loc10_)
                              {
                              }
                           }
                           else
                           {
                              §§goto(addr335);
                           }
                           §§goto(addr343);
                        }
                        else
                        {
                           §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                           if(_loc10_ || Boolean(param1))
                           {
                              §§goto(addr329);
                           }
                           §§goto(addr401);
                        }
                     }
                     §§push(4);
                     if(!(_loc10_ || Boolean(param2)))
                     {
                        §§goto(addr445);
                     }
                     §§goto(addr450);
                  }
                  if(§§pop() != §§pop())
                  {
                     continue;
                  }
                  if(!(_loc9_ && Boolean(this)))
                  {
                     §§goto(addr270);
                     §§push(_loc4_.resourceConfig.type);
                  }
                  §§goto(addr227);
               }
               if(§§pop() == "TIME")
               {
                  if(!_loc10_)
                  {
                     continue;
                  }
                  this._valueTimer = _loc4_.outputAmount;
                  if(_loc9_)
                  {
                  }
                  §§goto(addr212);
               }
               §§goto(addr185);
            }
            return;
         }
         this._valueTimer = 0;
         if(!_loc9_)
         {
            §§goto(addr86);
         }
         §§goto(addr91);
      }
      
      private static function resourceToIcon(param1:String) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(_loc4_ || _loc3_)
         {
            §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
            if(_loc4_ || Boolean(param1))
            {
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(0);
                        if(_loc3_ && Boolean(param1))
                        {
                           addr128:
                        }
                     }
                     §§goto(addr141);
                  }
                  else
                  {
                     §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                     if(_loc4_ || MasteryBonusVo)
                     {
                        §§push(_loc2_);
                        if(!(_loc3_ && MasteryBonusVo))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§push(1);
                                 if(_loc4_)
                                 {
                                    §§goto(addr128);
                                 }
                              }
                              §§goto(addr141);
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                           }
                        }
                     }
                  }
               }
               §§goto(addr132);
            }
            addr132:
            if(§§pop() !== §§pop())
            {
               §§push(3);
            }
            addr141:
            switch(§§pop())
            {
               case 0:
                  §§push("layer_cc_icon");
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     return §§pop();
                  }
                  §§goto(addr31);
                  break;
               case 1:
                  §§push("pp_icon");
                  if(!_loc3_)
                  {
                     addr31:
                     return §§pop();
                  }
                  break;
               case 2:
                  §§push("ep_icon");
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     return §§pop();
                  }
                  break;
               default:
                  §§push("");
            }
            return §§pop();
            §§push(_loc2_);
         }
         §§push(2);
         if(_loc3_)
         {
         }
         §§goto(addr141);
      }
      
      public function get gfxId() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this._tag);
         loop0:
         while(true)
         {
            var _loc1_:* = §§pop();
            if(_loc2_)
            {
               §§push(ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY);
               if(!_loc3_)
               {
                  §§push(_loc1_);
                  if(_loc2_ || _loc2_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(0);
                           if(_loc2_)
                           {
                           }
                        }
                        else
                        {
                           addr188:
                           §§push(3);
                           if(_loc3_)
                           {
                              addr212:
                           }
                        }
                        addr191:
                     }
                     else
                     {
                        §§push(ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY);
                        if(_loc2_)
                        {
                           §§push(_loc1_);
                           if(!(_loc3_ && _loc1_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§push(1);
                                    if(!_loc2_)
                                    {
                                       §§goto(addr191);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY);
                                 if(_loc2_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc2_)
                                    {
                                    }
                                    addr199:
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          addr202:
                                          §§push(4);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr212);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       addr216:
                                       if(ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY !== _loc1_)
                                       {
                                          §§push(6);
                                       }
                                    }
                                 }
                              }
                              addr217:
                              §§push(5);
                              if(_loc3_ && _loc1_)
                              {
                              }
                           }
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY);
                              if(_loc2_)
                              {
                              }
                           }
                           §§goto(addr217);
                        }
                        §§push(_loc1_);
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr216);
                     }
                     §§goto(addr230);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr188);
                     }
                     else
                     {
                        §§goto(addr202);
                     }
                  }
                  else
                  {
                     §§push(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr216);
                  }
                  §§goto(addr230);
               }
               §§push(_loc1_);
               if(_loc2_)
               {
                  §§goto(addr199);
               }
               §§goto(addr216);
            }
            §§push(2);
            if(_loc3_ && _loc2_)
            {
               §§goto(addr191);
            }
            addr230:
            switch(§§pop())
            {
               case 0:
                  §§push(resourceToIcon(this._baseResource));
                  if(!(_loc3_ && _loc1_))
                  {
                     return §§pop();
                  }
                  addr36:
                  return §§pop();
                  break;
               case 1:
                  §§push(resourceToIcon(this._needResource));
                  if(_loc2_)
                  {
                     §§goto(addr36);
                     break;
                  }
                  continue;
               case 2:
                  §§push("xp_icon");
                  if(!(_loc3_ && _loc3_))
                  {
                     return §§pop();
                  }
                  break;
               case 3:
                  §§push("layer_energy_icon");
                  if(_loc2_)
                  {
                     return §§pop();
                  }
                  break loop0;
               case 4:
                  §§push("layer_sad_icon");
                  if(_loc2_ || Boolean(this))
                  {
                     return §§pop();
                  }
                  break loop0;
               case 5:
                  §§push("timer_clock");
                  if(_loc2_ || _loc3_)
                  {
                     break loop0;
                  }
                  break;
               default:
                  §§push("");
            }
            return §§pop();
         }
         return §§pop();
      }
      
      public function get locaId() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this._tag;
         if(_loc3_ || _loc2_)
         {
            §§push(ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(_loc1_);
               if(!(_loc2_ && _loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(_loc2_)
                        {
                           addr202:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY);
                     if(!_loc2_)
                     {
                        §§push(_loc1_);
                        if(_loc3_ || _loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc3_)
                              {
                                 addr168:
                                 §§push(3);
                                 if(_loc2_ && _loc3_)
                                 {
                                    §§goto(addr202);
                                 }
                              }
                              addr176:
                           }
                           else
                           {
                              §§push(ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY);
                              if(_loc3_)
                              {
                              }
                              addr186:
                              §§push(_loc1_);
                              if(_loc3_)
                              {
                                 addr189:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       addr192:
                                       §§push(4);
                                       if(!_loc2_)
                                       {
                                          §§goto(addr202);
                                       }
                                       else
                                       {
                                          addr215:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    addr205:
                                    §§push(ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY);
                                    §§push(_loc1_);
                                 }
                                 addr207:
                                 §§push(5);
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§goto(addr215);
                                 }
                              }
                           }
                        }
                        addr206:
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr207);
                        }
                        else
                        {
                           §§push(6);
                        }
                     }
                     §§push(_loc1_);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr189);
                  }
                  §§goto(addr220);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§push(2);
                     if(!_loc3_)
                     {
                        §§goto(addr176);
                     }
                  }
                  §§goto(addr220);
               }
               else
               {
                  §§push(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr186);
               }
            }
            §§push(_loc1_);
            if(!_loc2_)
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc2_)
                  {
                     §§goto(addr168);
                  }
                  else
                  {
                     §§goto(addr192);
                  }
               }
               else
               {
                  §§push(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr186);
                  }
                  §§goto(addr205);
               }
               §§goto(addr220);
            }
            §§goto(addr206);
         }
         §§push(1);
         if(_loc2_)
         {
            §§goto(addr176);
         }
         addr220:
         switch(§§pop())
         {
            case 0:
               §§push("rent");
               if(!_loc2_)
               {
                  return §§pop();
               }
               §§goto(addr43);
               break;
            case 1:
               §§push("need");
               if(!_loc2_)
               {
                  return §§pop();
               }
               §§goto(addr50);
               break;
            case 2:
               §§push("xp");
               if(_loc3_)
               {
                  addr43:
                  return §§pop();
               }
               §§goto(addr67);
               break;
            case 3:
               §§push("energy");
               if(_loc3_)
               {
                  addr50:
                  return §§pop();
               }
               break;
            case 4:
               §§push("mood");
               if(!(_loc2_ && _loc3_))
               {
                  addr67:
                  return §§pop();
               }
               break;
            case 5:
               §§push("time");
               if(!_loc2_)
               {
                  break;
               }
               §§goto(addr223);
               break;
            default:
               addr223:
               return §§pop();
               return "";
         }
         return §§pop();
      }
      
      public function get value() : Number
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this._tag;
         if(_loc2_ || Boolean(this))
         {
            §§push(ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY);
            if(_loc2_ || Boolean(_loc1_))
            {
               §§push(_loc1_);
               if(!_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(0);
                        if(_loc3_ && _loc2_)
                        {
                           addr194:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY);
                     if(_loc2_ || _loc3_)
                     {
                        §§push(_loc1_);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                    addr257:
                                 }
                              }
                              else
                              {
                                 addr234:
                                 §§push(4);
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY);
                              if(_loc2_)
                              {
                                 §§push(_loc1_);
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc2_ || Boolean(_loc1_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY);
                                       if(_loc3_ && Boolean(_loc1_))
                                       {
                                       }
                                       addr228:
                                       §§push(_loc1_);
                                       if(_loc2_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc2_)
                                             {
                                                §§goto(addr234);
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY);
                                          }
                                       }
                                    }
                                    addr249:
                                    §§push(5);
                                    if(!(_loc3_ && Boolean(_loc1_)))
                                    {
                                       §§goto(addr257);
                                    }
                                 }
                                 addr207:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc2_ || _loc3_)
                                    {
                                       §§push(3);
                                       if(!_loc2_)
                                       {
                                          §§goto(addr257);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr234);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§goto(addr228);
                                    }
                                 }
                              }
                           }
                        }
                     }
                     §§push(_loc1_);
                  }
                  §§goto(addr262);
               }
               §§goto(addr248);
            }
            §§push(_loc1_);
            if(_loc2_)
            {
               §§goto(addr207);
            }
            addr248:
            if(§§pop() === §§pop())
            {
               §§goto(addr249);
            }
            else
            {
               §§push(6);
            }
            §§goto(addr262);
         }
         §§push(2);
         if(_loc2_ || _loc3_)
         {
            §§goto(addr194);
         }
         addr262:
         if(_loc2_)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(this.resourceToValue(this._baseResource));
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
                  §§goto(addr62);
                  break;
               case 1:
                  §§push(this.resourceToValue(this._needResource));
                  if(_loc2_)
                  {
                     return §§pop();
                  }
                  §§goto(addr86);
                  break;
               case 2:
                  §§push(this._valueXP);
                  if(!(_loc3_ && _loc2_))
                  {
                     return §§pop();
                  }
                  break;
               case 3:
                  §§push(this._valueEnergy);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr62:
                     return §§pop();
                  }
                  break;
               case 4:
                  §§push(this._valueMood);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     break;
                  }
                  §§goto(addr86);
                  break;
               case 5:
                  addr86:
                  return §§pop();
                  return this._valueTimer;
               default:
                  return 0;
            }
            return §§pop();
         }
         return §§pop();
      }
      
      private function resourceToValue(param1:String) : Number
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(!_loc4_)
         {
            §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
            if(!_loc4_)
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                     }
                     §§goto(addr133);
                  }
                  else
                  {
                     §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(_loc2_);
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                        addr119:
                        if(§§pop() !== §§pop())
                        {
                           §§push(3);
                        }
                        §§goto(addr133);
                     }
                  }
                  addr120:
                  §§push(2);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     addr128:
                  }
                  §§goto(addr133);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(1);
                     if(_loc4_ && Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr133);
               }
               else
               {
                  §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
               }
               §§goto(addr120);
            }
            §§goto(addr119);
            §§push(_loc2_);
         }
         §§push(0);
         if(!(_loc3_ || Boolean(_loc2_)))
         {
            §§goto(addr128);
         }
         addr133:
         switch(§§pop())
         {
            case 0:
               §§push(this._valueCC);
               if(!_loc4_)
               {
                  return §§pop();
               }
               §§goto(addr32);
               break;
            case 1:
               §§push(this._valuePP);
               if(!_loc4_)
               {
                  addr32:
                  return §§pop();
               }
               break;
            case 2:
               §§push(this._valueEP);
               if(_loc3_ || _loc3_)
               {
                  return §§pop();
               }
               break;
            default:
               §§push(this._valueCC);
         }
         return §§pop();
      }
      
      public function get tag() : String
      {
         return this._tag;
      }
   }
}

