package net.bigpoint.cityrama.model.field.vo
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MysteryBuildingPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   
   public class MysteryBuildingObjectVo extends SpecialFieldObjectVo
   {
      public static const EVENT_CONSTRUCTION_TERM_CHANGED:String = "EVENT_CONSTRUCTION_TERM_CHANGED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         EVENT_CONSTRUCTION_TERM_CHANGED = "EVENT_CONSTRUCTION_TERM_CHANGED";
      }
      
      private var _constructionTerm:uint = 1;
      
      private var _constructionTimer:Timer;
      
      private var _constructionTimeLeft:Number;
      
      private var _unwrapProgressIsRunning:Boolean = false;
      
      private var _totalConstructionTime:Number;
      
      public function MysteryBuildingObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super(param1);
            if(!_loc3_)
            {
               this._constructionTimer = new Timer(1000);
            }
         }
      }
      
      public function get currentMysteryConstructionPhase() : PhaseDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(!_loc5_)
         {
            if(!_buildingDTO)
            {
            }
            §§goto(addr68);
         }
         for each(_loc1_ in _buildingDTO.activePhases)
         {
            if(!_loc5_)
            {
               if(_loc1_.config.phaseType == ServerPhaseTypes.MYSTERY_CONSTRUCTION)
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     return _loc1_;
                  }
               }
            }
         }
         addr68:
         return null;
      }
      
      public function startConstructionTime() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this.currentMysteryConstructionPhase != null)
            {
               if(!(_loc1_ && _loc2_))
               {
                  this.clearTimer();
                  if(!(_loc1_ && _loc2_))
                  {
                     this._constructionTerm = 0;
                     if(_loc2_)
                     {
                        this._totalConstructionTime = Math.floor(this.currentMysteryConstructionPhase.config.durationConfig.duration / 1000);
                        if(!_loc1_)
                        {
                           this._constructionTimeLeft = this.currentMysteryConstructionPhase.timeLeft;
                           if(_loc2_)
                           {
                           }
                        }
                        this._constructionTimeLeft = Math.floor(this._constructionTimeLeft / 1000);
                        if(_loc1_)
                        {
                        }
                        addr104:
                        this._constructionTimer.addEventListener(TimerEvent.TIMER,this.handleConstructionInterval);
                     }
                     addr94:
                     this._constructionTimer.start();
                     if(!(_loc1_ && _loc2_))
                     {
                        §§goto(addr104);
                     }
                  }
               }
            }
            §§goto(addr111);
         }
         this.checkConstructionTerm();
         if(_loc2_ || _loc2_)
         {
            §§goto(addr94);
         }
         addr111:
      }
      
      private function clearTimer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._constructionTimer.stop();
            if(!(_loc1_ && Boolean(this)))
            {
               this._constructionTimer.reset();
               if(_loc1_ && _loc1_)
               {
               }
            }
            §§goto(addr62);
         }
         this._constructionTimer.removeEventListener(TimerEvent.TIMER,this.handleConstructionInterval);
         addr62:
      }
      
      private function handleConstructionInterval(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this);
            §§push(this._constructionTimeLeft);
            if(!_loc2_)
            {
               §§push(§§pop() - 1);
            }
            §§pop()._constructionTimeLeft = §§pop();
            if(_loc3_)
            {
            }
            §§goto(addr27);
         }
         this.checkConstructionTerm();
         addr27:
      }
      
      public function get constructionTerm() : uint
      {
         return this._constructionTerm;
      }
      
      public function get mysteryResultFieldItemSize() : Number
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MysteryBuildingPhaseDTO = this.currentMysteryConstructionPhase as MysteryBuildingPhaseDTO;
         if(_loc2_)
         {
            if(_loc1_ == null)
            {
               if(_loc3_)
               {
               }
            }
            return _loc1_.mysteryResultFieldItemSize;
         }
         return 3;
      }
      
      private function checkConstructionTerm() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(this.constructionTerm);
         if(!_loc5_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(this.mysteryResultFieldItemSize);
         if(!(_loc5_ && _loc1_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc4_)
         {
            §§push(this._constructionTimeLeft);
            if(!_loc5_)
            {
               §§push(§§pop() <= 1);
               if(_loc4_ || _loc2_)
               {
                  §§push(§§pop());
                  if(_loc4_ || _loc3_)
                  {
                     if(!§§pop())
                     {
                        if(_loc4_ || _loc2_)
                        {
                           §§pop();
                           if(!_loc5_)
                           {
                              §§push(this.isHarvestReady);
                              if(!_loc5_)
                              {
                                 §§push(§§pop());
                                 if(_loc5_)
                                 {
                                 }
                              }
                           }
                           addr227:
                           if(_loc1_ != this.constructionTerm)
                           {
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 addr238:
                                 dispatchEvent(new Event(EVENT_CONSTRUCTION_TERM_CHANGED,true,true));
                              }
                           }
                           return;
                           addr88:
                        }
                        addr123:
                        if(!§§pop())
                        {
                           this._constructionTerm = 1;
                           if(!_loc5_)
                           {
                              §§goto(addr227);
                           }
                        }
                        §§goto(addr238);
                     }
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                           this._constructionTerm = _loc2_;
                           if(_loc4_)
                           {
                              this.stopConstructionTime();
                              if(_loc5_ && _loc1_)
                              {
                                 addr119:
                                 §§push(this.halfDone);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr123);
                              }
                              §§goto(addr238);
                           }
                           §§goto(addr88);
                        }
                     }
                     else
                     {
                        §§push(this._constructionTimeLeft);
                     }
                  }
                  addr106:
                  if(!§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr123);
               }
               addr109:
               §§pop();
               if(!_loc5_)
               {
                  §§goto(addr119);
               }
            }
            §§push(this._totalConstructionTime);
            if(_loc4_ || _loc3_)
            {
               §§push(§§pop() / 2);
            }
            §§push(§§pop() <= §§pop());
            if(!_loc5_)
            {
               §§goto(addr106);
               §§push(§§pop());
            }
            §§goto(addr109);
         }
         var _loc3_:* = _loc2_;
         if(_loc4_)
         {
            §§push(1);
            if(_loc4_)
            {
               §§push(_loc3_);
               if(!_loc5_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc5_ && _loc3_))
                     {
                        §§push(0);
                        if(_loc5_ && _loc1_)
                        {
                           addr191:
                        }
                     }
                     addr210:
                     switch(§§pop())
                     {
                        case 0:
                        case 1:
                           this._constructionTerm = 1;
                           if(!_loc5_)
                           {
                              addr214:
                           }
                           break;
                        case 2:
                           this._constructionTerm = 2;
                           if(_loc5_)
                           {
                           }
                           §§goto(addr214);
                        default:
                           §§goto(addr214);
                     }
                     §§goto(addr227);
                  }
                  else
                  {
                     §§push(2);
                     if(_loc4_)
                     {
                        §§push(_loc3_);
                        if(_loc4_ || Boolean(this))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§push(1);
                                 if(!(_loc5_ && Boolean(this)))
                                 {
                                    §§goto(addr191);
                                 }
                              }
                           }
                           else
                           {
                              §§push(3);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(_loc3_);
                              }
                           }
                           §§goto(addr210);
                        }
                     }
                  }
                  addr205:
                  §§goto(addr210);
               }
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
            }
            §§goto(addr210);
         }
         §§push(2);
         if(_loc4_)
         {
            §§goto(addr205);
         }
         §§goto(addr210);
      }
      
      private function get halfDone() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.currentMysteryConstructionPhase);
            if(!_loc1_)
            {
               §§goto(addr71);
            }
            §§push(§§pop().expirationTime);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this.currentMysteryConstructionPhase.config.durationConfig.duration);
               if(!(_loc1_ && _loc1_))
               {
                  §§push(§§pop() / 2);
               }
               §§push(§§pop() - §§pop());
            }
            if(§§pop() <= currentTimeStamp)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr71);
         }
         §§push(true);
         if(_loc2_)
         {
            return §§pop();
         }
         addr71:
         if(§§pop())
         {
            if(_loc2_)
            {
               §§push(this.currentMysteryConstructionPhase);
            }
         }
         return false;
      }
      
      public function stopConstructionTime() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.clearTimer();
            if(_loc1_)
            {
               this._totalConstructionTime = 0;
               if(_loc2_)
               {
               }
            }
            §§goto(addr39);
         }
         this._constructionTimeLeft = 0;
         addr39:
      }
      
      public function updateConstructionTime() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._constructionTimeLeft = this.currentMysteryConstructionPhase.timeLeft;
            if(_loc1_ || Boolean(this))
            {
               this._constructionTimeLeft = Math.floor(this._constructionTimeLeft / 1000);
               if(_loc1_ || Boolean(this))
               {
               }
            }
            §§goto(addr51);
         }
         this.checkConstructionTerm();
         addr51:
      }
      
      public function get unwrapProgressIsRunning() : Boolean
      {
         return this._unwrapProgressIsRunning;
      }
      
      public function set unwrapProgressIsRunning(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._unwrapProgressIsRunning = param1;
         }
      }
      
      override public function get isHarvestReady() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(_loc4_)
         {
            if(!_buildingDTO)
            {
            }
            §§goto(addr117);
         }
         var _loc2_:int = 0;
         var _loc3_:* = _buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(Boolean(_loc1_));
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop());
                     if(_loc4_ || Boolean(_loc1_))
                     {
                        if(§§pop())
                        {
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              §§pop();
                              if(_loc4_)
                              {
                                 §§push(_loc1_.config.phaseType == ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                                 if(_loc4_)
                                 {
                                 }
                                 addr105:
                                 §§pop();
                                 if(_loc4_)
                                 {
                                    addr110:
                                    §§push(_loc1_.expirationTime <= currentTimeStamp);
                                    break;
                                 }
                                 continue;
                              }
                              addr86:
                              §§push(_loc1_.timeLeft);
                              if(_loc4_)
                              {
                                 §§push(§§pop() == 0);
                                 if(_loc4_)
                                 {
                                 }
                                 break;
                              }
                              §§goto(addr110);
                           }
                           §§push(§§pop());
                        }
                        if(!§§pop())
                        {
                           continue;
                        }
                        if(_loc4_)
                        {
                           §§goto(addr86);
                        }
                        §§goto(addr110);
                     }
                     if(!§§pop())
                     {
                        if(_loc4_)
                        {
                           §§goto(addr105);
                        }
                     }
                  }
                  break;
               }
               continue;
            }
            addr117:
            return false;
         }
         return §§pop();
      }
   }
}

