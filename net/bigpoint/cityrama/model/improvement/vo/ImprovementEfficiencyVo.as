package net.bigpoint.cityrama.model.improvement.vo
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEffectDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   
   public class ImprovementEfficiencyVo
   {
      private static const _clientTags:Vector.<String>;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && ImprovementEfficiencyVo))
      {
         _clientTags = new <String>[ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY,ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY,ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY,ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY,ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY,ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY];
      }
      
      private var _confDto:ConfigEffectDTO;
      
      private var _tag:String;
      
      public function ImprovementEfficiencyVo(param1:ConfigEffectDTO)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigOutputDTO = null;
         if(_loc5_ || Boolean(this))
         {
            super();
            if(_loc6_)
            {
            }
            §§goto(addr30);
         }
         this._confDto = param1;
         addr30:
         var _loc3_:int = 0;
         for each(_loc2_ in this._confDto.targetOutputList)
         {
            if(!_loc6_)
            {
               §§push(_loc2_.tagConfig == null);
               if(_loc5_)
               {
                  §§push(!§§pop());
                  if(!_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_ && Boolean(_loc3_))
                        {
                        }
                     }
                  }
                  §§pop();
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(_clientTags.indexOf(_loc2_.tagConfig.tagName) == -1);
                     if(_loc5_)
                     {
                        §§push(!§§pop());
                     }
                  }
               }
               if(!§§pop())
               {
                  continue;
               }
               if(_loc6_ && Boolean(_loc3_))
               {
                  continue;
               }
            }
            this._tag = _loc2_.tagConfig.tagName;
         }
      }
      
      public function get moreIsGood() : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this.tag;
         if(!_loc3_)
         {
            §§push(ServerTagConstants.IM_RESIDENTIAL_BASIC_EFFICIENCY);
            if(!_loc3_)
            {
               §§push(_loc1_);
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        addr129:
                        §§push(3);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           addr137:
                        }
                        else
                        {
                           addr173:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerTagConstants.IM_RESIDENTIAL_NEED_EFFICIENCY);
                     if(_loc2_)
                     {
                        §§push(_loc1_);
                        if(!(_loc3_ && _loc2_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr110:
                                 §§push(2);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§goto(addr137);
                           }
                           else
                           {
                              §§push(ServerTagConstants.IM_RESIDENTIAL_XP_EFFICIENCY);
                              if(_loc2_)
                              {
                                 §§push(_loc1_);
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                                 addr177:
                                 if(§§pop() !== §§pop())
                                 {
                                    §§push(6);
                                 }
                              }
                           }
                        }
                        addr121:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr129);
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.IM_MOOD_CONSUMPTION_EFFICIENCY);
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     addr147:
                     §§push(_loc1_);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr155:
                        if(§§pop() === §§pop())
                        {
                           if(!_loc3_)
                           {
                              addr158:
                              §§push(4);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr173);
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.IM_RESIDENTIAL_TIMER_EFFICIENCY);
                        }
                     }
                     §§goto(addr177);
                  }
                  §§goto(addr191);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr110);
                  }
                  else
                  {
                     §§goto(addr158);
                  }
               }
               else
               {
                  §§push(ServerTagConstants.IM_ENERGY_CONSUMPTION_EFFICIENCY);
                  if(_loc2_)
                  {
                     §§push(_loc1_);
                     if(_loc2_)
                     {
                        §§goto(addr121);
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr147);
               }
               §§goto(addr191);
            }
            §§goto(addr177);
            §§push(_loc1_);
         }
         §§push(5);
         if(_loc3_ && _loc2_)
         {
         }
         addr191:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
               §§push(true);
               if(_loc2_)
               {
                  return §§pop();
               }
               break;
            case 3:
            case 4:
            case 5:
               §§push(false);
               if(_loc2_ || Boolean(_loc1_))
               {
                  return §§pop();
               }
               break;
            default:
               §§push(false);
         }
         return §§pop();
      }
      
      public function get tag() : String
      {
         return this._tag;
      }
      
      public function get value() : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ConfigOutputDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._confDto.targetOutputList;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_)
               {
                  break;
               }
               §§push(_loc1_.tagConfig == null);
               if(_loc5_ && _loc3_)
               {
                  §§pop();
                  if(!_loc5_)
                  {
                     §§goto(addr76);
                     §§push(_clientTags.indexOf(_loc1_.tagConfig.tagName) == -1);
                  }
               }
               if(!§§pop())
               {
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr76:
               if(§§pop())
               {
                  if(_loc4_ || _loc3_)
                  {
                     break;
                  }
               }
            }
            return -1;
         }
         return _loc1_.outputAmount;
      }
   }
}

