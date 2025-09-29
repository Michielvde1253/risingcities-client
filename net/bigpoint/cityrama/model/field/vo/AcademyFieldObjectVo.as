package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.EducationPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   
   public class AcademyFieldObjectVo extends SpecialFieldObjectVo implements ITimerInterest
   {
      public static const ACADEMY_MODE_START:uint = 0;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         ACADEMY_MODE_START = 0;
         if(_loc1_)
         {
         }
         §§goto(addr38);
      }
      
      public static const ACADEMY_MODE_WAIT:uint = 1;
      
      if(_loc2_)
      {
         §§goto(addr38);
      }
      addr38:
      
      public static const ACADEMY_MODE_FINISH:uint = 2;
      
      private var _currentAcademyMode:uint = 0;
      
      public function AcademyFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super(param1);
         }
      }
      
      public function get currentAcademyMode() : uint
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.educationIsDone);
            if(_loc1_ || _loc1_)
            {
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(ACADEMY_MODE_FINISH);
                     if(!(_loc2_ && _loc2_))
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr87);
               }
               §§push(this.educationIsIdle);
            }
            if(§§pop())
            {
               if(_loc1_ || _loc2_)
               {
                  §§push(ACADEMY_MODE_START);
                  if(!(_loc2_ && _loc2_))
                  {
                     return §§pop();
                  }
               }
               §§goto(addr87);
            }
         }
         addr87:
         ACADEMY_MODE_WAIT;
         return §§pop();
      }
      
      public function get educationIsDone() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(buildingDTO == null);
            if(!_loc2_)
            {
               §§push(§§pop());
               if(!(_loc2_ && _loc1_))
               {
                  if(!§§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                        §§pop();
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(this.educationPhase);
                           if(_loc1_ || _loc1_)
                           {
                              §§push(§§pop() == null);
                              if(_loc2_ && _loc2_)
                              {
                              }
                              addr104:
                              §§push(§§pop());
                              if(!_loc2_)
                              {
                                 §§goto(addr153);
                              }
                           }
                           addr87:
                           §§push(§§pop().behaviourEndTime);
                           if(!_loc2_)
                           {
                              §§push(0);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(!_loc2_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc1_)
                                    {
                                       §§goto(addr104);
                                    }
                                 }
                                 §§goto(addr110);
                              }
                           }
                           §§goto(addr151);
                        }
                        addr83:
                        §§push(this.educationPhase);
                        if(_loc1_)
                        {
                           §§goto(addr87);
                        }
                        §§goto(addr150);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr150);
                  }
                  §§goto(addr83);
               }
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr153:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     addr110:
                     §§pop();
                     if(_loc1_)
                     {
                        addr150:
                        §§push(this.educationPhase);
                        if(_loc1_ || _loc2_)
                        {
                           addr151:
                           §§push(§§pop().behaviourEndTime);
                           if(_loc1_)
                           {
                              §§push(§§pop() < currentTimeStamp + 500);
                              if(_loc1_ || _loc1_)
                              {
                                 §§push(§§pop());
                              }
                           }
                           §§push(§§pop() == 0);
                        }
                        §§goto(addr151);
                        §§push(§§pop().behaviourTimeLeft);
                     }
                     §§goto(addr150);
                     §§push(this.educationPhase);
                  }
               }
               return §§pop();
            }
            addr147:
            §§pop();
            §§goto(addr110);
         }
         §§push(false);
         if(_loc1_)
         {
            return §§pop();
         }
         §§goto(addr147);
      }
      
      public function get educationIsIdle() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(buildingDTO == null);
            if(!_loc1_)
            {
               §§push(§§pop());
               if(_loc2_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop();
                        addr136:
                        if(_loc2_ || _loc1_)
                        {
                           §§push(this.educationPhase);
                           if(!_loc1_)
                           {
                              §§push(§§pop() == null);
                              if(_loc2_ || _loc1_)
                              {
                              }
                              §§goto(addr86);
                           }
                           addr137:
                           §§push(§§pop().behaviourEndTime);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(0);
                              if(!_loc1_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr139);
                              }
                              addr138:
                              addr139:
                              return §§pop();
                              §§push(§§pop() == §§pop());
                           }
                           §§goto(addr138);
                           §§push(0);
                        }
                        §§goto(addr137);
                        §§push(this.educationPhase.behaviourTimeLeft);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr139);
                  }
                  §§push(this.educationPhase);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§goto(addr137);
                  }
                  §§goto(addr136);
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr139);
            }
            §§pop();
            §§goto(addr136);
         }
         §§push(false);
         if(!(_loc1_ && _loc1_))
         {
            addr86:
            return §§pop();
         }
         §§goto(addr139);
      }
      
      public function get educationPhase() : EducationPhaseDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         for each(_loc1_ in activePhases)
         {
            if(_loc5_ || Boolean(_loc1_))
            {
               if(_loc1_.config.phaseType == ServerPhaseTypes.EDUCATION)
               {
                  if(_loc5_)
                  {
                     return _loc1_ as EducationPhaseDTO;
                  }
               }
            }
         }
         return null;
      }
      
      override public function get percentageOfRemainingTimer() : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            §§push(isConnectedToStreet);
            if(!(_loc5_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     §§pop();
                     if(_loc5_ && Boolean(this))
                     {
                     }
                     addr97:
                     §§push(this.educationPhase.config.durationConfig.duration + buildingDTO.professionals[0].extendedCount * configPlayfieldItemVo.educationBasicTime);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        _loc2_ = §§pop();
                        if(_loc4_)
                        {
                           §§push(_loc1_);
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() / _loc2_);
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr153);
                        }
                        addr152:
                        addr153:
                        return §§pop();
                        §§push(_loc3_);
                     }
                     §§push(§§pop());
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        _loc3_ = §§pop();
                        if(_loc4_)
                        {
                           §§goto(addr152);
                        }
                        else
                        {
                           §§goto(addr166);
                        }
                     }
                     §§goto(addr153);
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         if(§§pop())
         {
            if(_loc4_)
            {
               §§push(this.educationPhase);
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  §§push(§§pop().behaviourEndTime);
                  if(_loc4_)
                  {
                     §§push(§§pop() - currentTimeStamp);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(§§pop());
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                     _loc1_ = §§pop();
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§goto(addr97);
                     }
                  }
               }
               §§goto(addr97);
            }
            §§goto(addr166);
         }
         else if(isUnderConstruction())
         {
            if(!_loc5_)
            {
               addr166:
               return super.percentageOfRemainingTimer;
            }
         }
         !isUnderConstruction();
         return -1;
      }
      
      public function tick(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            _currentTimestamp = param1;
         }
      }
   }
}

