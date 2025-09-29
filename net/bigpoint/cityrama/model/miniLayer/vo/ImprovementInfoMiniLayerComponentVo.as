package net.bigpoint.cityrama.model.miniLayer.vo
{
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerDisplayComponentVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.util.LocaUtils;
   
   public class ImprovementInfoMiniLayerComponentVo
   {
      public static const STATE_EXPIRED:String = "STATE_EXPIRED";
      
      public static const STATE_NEW:String = "STATE_NEW";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         STATE_EXPIRED = "STATE_EXPIRED";
         if(!(_loc2_ && _loc1_))
         {
            STATE_NEW = "STATE_NEW";
            if(_loc1_)
            {
            }
            §§goto(addr40);
         }
      }
      
      public static const STATE_RUNNING:String = "STATE_RUNNING";
      
      addr40:
      
      private var _improvementVo:ImprovementVo;
      
      private var _state:String;
      
      private var _currentTime:Number = -1;
      
      public function ImprovementInfoMiniLayerComponentVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      public function set improvementVo(param1:ImprovementVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._improvementVo = param1;
         }
      }
      
      public function set state(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._state = param1;
         }
      }
      
      public function get improvementGfx() : BriskDynaVo
      {
         return ImprovementLayerProxy.improvementGfx(this._improvementVo.config);
      }
      
      public function get improvementBackground() : BriskDynaVo
      {
         return ImprovementLayerProxy.improvementBackground(this._improvementVo.config.quality);
      }
      
      public function get improvementBadge() : BriskDynaVo
      {
         return ImprovementLayerProxy.improvementQualityBadge(this._improvementVo.config.quality);
      }
      
      public function get name() : String
      {
         return ImprovementLayerProxy.improvementName(this._improvementVo.config,true);
      }
      
      public function get timerDisplayVo() : TimerDisplayComponentVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerDisplayComponentVo = new TimerDisplayComponentVo();
         if(_loc3_ || _loc2_)
         {
            §§push(this._state);
            if(!_loc2_)
            {
               §§push(STATE_EXPIRED);
               if(!_loc2_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc2_)
                     {
                        _loc1_.label = LocaUtils.getDuration(0);
                        if(!(_loc3_ || _loc2_))
                        {
                           addr82:
                           §§push(this._improvementVo);
                           if(!(_loc2_ && _loc2_))
                           {
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                    addr94:
                                    §§push(this._improvementVo);
                                 }
                              }
                           }
                        }
                        if(§§pop().runtime != -1)
                        {
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                     }
                     _loc1_.progress = 0.05;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.barColours = ProgressBarComponent.RED_BAR;
                        if(_loc2_ && _loc3_)
                        {
                           addr131:
                           _loc1_.progress = 1;
                        }
                     }
                     else
                     {
                        §§goto(addr94);
                     }
                  }
                  else
                  {
                     §§push(this._state);
                  }
                  §§goto(addr134);
               }
               §§goto(addr79);
            }
            addr79:
            if(§§pop() == §§pop())
            {
               if(_loc3_)
               {
                  §§goto(addr82);
               }
               §§goto(addr131);
            }
            addr134:
            return _loc1_;
            §§push(STATE_NEW);
         }
         §§push(_loc1_);
         §§push(LocaUtils);
         §§push(this._improvementVo.runtime);
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(§§pop() / 1000);
         }
         §§pop().label = §§pop().getDuration(§§pop());
         if(_loc3_)
         {
            §§goto(addr131);
         }
         §§goto(addr134);
      }
      
      public function get harvestProgressVo() : TimerBarComponentVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponentVo = null;
         if(_loc3_ || _loc3_)
         {
            §§push(this._state == STATE_RUNNING);
            if(_loc3_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr57);
                  }
               }
               §§goto(addr56);
            }
            addr55:
            addr56:
            if(§§pop())
            {
               §§goto(addr57);
            }
            addr57:
            _loc1_ = new TimerBarComponentVo();
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.cycleLength = this._improvementVo.config.lifetime;
               if(!_loc2_)
               {
                  _loc1_.startTime = this._improvementVo.startTime;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.targetTime = this._improvementVo.expirationTime;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  _loc1_.currentTime = this._currentTime;
                  if(!_loc2_)
                  {
                     return _loc1_;
                  }
               }
            }
            return null;
            §§push(!§§pop());
         }
         §§push(this._currentTime == -1);
         if(_loc3_)
         {
            §§goto(addr55);
         }
         §§goto(addr56);
      }
      
      public function get showDelete() : Boolean
      {
         return this._state == STATE_EXPIRED;
      }
      
      public function get showTimerDisplay() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._state);
            if(_loc2_ || _loc1_)
            {
               §§push(STATE_RUNNING);
               if(!(_loc1_ && _loc2_))
               {
                  §§goto(addr97);
               }
               §§goto(addr62);
            }
            addr62:
            §§push(§§pop() == §§pop());
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr99);
               }
               §§goto(addr91);
            }
            addr97:
            if(§§pop() != §§pop())
            {
               if(!_loc1_)
               {
                  §§push(true);
                  if(_loc2_ || _loc2_)
                  {
                     return §§pop();
                  }
                  addr81:
                  §§pop();
                  if(_loc2_)
                  {
                     §§push(this._improvementVo.runtime == -1);
                     if(!_loc1_)
                     {
                        addr91:
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                           §§goto(addr99);
                        }
                     }
                  }
               }
               addr99:
               return §§pop();
               §§push(false);
            }
            else
            {
               §§push(this._state);
            }
            return §§pop();
            §§push(STATE_RUNNING);
         }
         §§push(true);
         if(_loc2_)
         {
            §§goto(addr97);
         }
         else
         {
            §§goto(addr99);
         }
      }
      
      public function get smallLabelText() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._state);
            if(_loc1_ || Boolean(this))
            {
               §§push(STATE_EXPIRED);
               if(!_loc2_)
               {
                  if(§§pop() == §§pop())
                  {
                     §§goto(addr115);
                  }
                  §§push(this._state);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr115);
               }
               addr70:
               §§push(§§pop() == §§pop());
               if(!_loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                     }
                  }
                  §§goto(addr103);
               }
               §§pop();
               if(_loc1_)
               {
               }
               §§goto(addr106);
            }
            §§push(STATE_NEW);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr70);
            }
            §§goto(addr103);
         }
         §§push(this._state);
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr103);
         }
         addr115:
         if(!_loc2_)
         {
            §§push(ResourceManager.getInstance());
            if(_loc1_)
            {
               §§push(§§pop().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.expired.label")));
               if(_loc1_)
               {
                  return §§pop();
               }
               addr103:
               if(§§pop() == STATE_RUNNING)
               {
                  if(!_loc2_)
                  {
                     addr106:
                     §§push(ResourceManager.getInstance());
                  }
               }
               return "";
            }
            return §§pop().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.equip.label"));
         }
      }
      
      public function set currentTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._currentTime = param1;
         }
      }
   }
}

