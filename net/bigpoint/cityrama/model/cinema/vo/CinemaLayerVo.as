package net.bigpoint.cityrama.model.cinema.vo
{
   import net.bigpoint.cityrama.model.common.vo.StepMarkerVo;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   
   public class CinemaLayerVo
   {
      private static const NO_VIDEOS_LEFT:uint = 1;
      
      private static const NO_VIDEOS_AVAILABLE_PROVIDER:uint = 2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NO_VIDEOS_LEFT = 1;
         if(_loc1_)
         {
            NO_VIDEOS_AVAILABLE_PROVIDER = 2;
         }
      }
      
      private var _maxViews:uint;
      
      private var _realCurrencyRewardAmount:uint = 0;
      
      private var _videosWatchedToday:uint = 0;
      
      private var _videoAvailableFromProvider:Boolean;
      
      private var _availabilityTimer:TimerBarComponentVo;
      
      public function CinemaLayerVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public function set videoAvailableFromProvider(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._videoAvailableFromProvider = param1;
         }
      }
      
      public function set videosWatchedToday(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._videosWatchedToday = param1;
         }
      }
      
      public function set availabilityTimer(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._availabilityTimer = param1;
         }
      }
      
      public function set maxViews(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._maxViews = param1;
         }
      }
      
      public function set realCurrencyRewardAmount(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._realCurrencyRewardAmount = param1;
         }
      }
      
      public function get videoAvailable() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._videoAvailableFromProvider);
            if(!_loc2_)
            {
               §§push(§§pop());
               if(_loc1_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr60:
                  if(§§pop())
                  {
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr73);
                  }
                  addr73:
                  return §§pop();
                  §§push(false);
               }
               §§pop();
               if(_loc1_ || _loc1_)
               {
                  §§push(this._videosWatchedToday < this.maxViews);
                  if(_loc1_)
                  {
                     §§goto(addr60);
                  }
               }
               §§goto(addr60);
            }
            §§goto(addr71);
         }
         §§push(true);
         if(_loc1_)
         {
            addr71:
            return §§pop();
         }
         §§goto(addr73);
      }
      
      public function get maxViews() : uint
      {
         return this._maxViews;
      }
      
      public function get videosLeftToday() : uint
      {
         return Math.max(this.maxViews - this._videosWatchedToday,0);
      }
      
      public function get flavourText() : String
      {
         return LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.flavour",[this.maxViews,this._realCurrencyRewardAmount]);
      }
      
      public function get headerText() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(this.videoAvailable)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§push(LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.header.available.capital"));
                  if(!_loc1_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr49);
            }
         }
         addr49:
         LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.header.unavailable.capital");
         return §§pop();
      }
      
      public function get layerText() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(_loc1_))
         {
            if(this.videoAvailable)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            var _loc1_:* = this.videoUnavailableReason;
            if(!(_loc2_ && _loc3_))
            {
               §§push(NO_VIDEOS_AVAILABLE_PROVIDER);
               if(!_loc2_)
               {
                  §§push(_loc1_);
                  if(!_loc2_)
                  {
                     §§goto(addr120);
                  }
                  §§goto(addr119);
               }
               addr119:
               if(§§pop() === §§pop())
               {
                  addr120:
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr133);
                  }
                  else
                  {
                     §§push(NO_VIDEOS_LEFT);
                  }
                  §§push(1);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr133);
               }
               else
               {
                  §§push(2);
               }
               addr133:
               switch(§§pop())
               {
                  case 0:
                     §§push(LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.text.unavailable.noAvailable"));
                     if(_loc3_ || _loc3_)
                     {
                        return §§pop();
                     }
                     break;
                  case 1:
                     §§push(LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.text.unavailable.noLeft"));
                     break;
                  default:
                     return "";
               }
               return §§pop();
               §§push(_loc1_);
            }
            §§push(0);
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr133);
         }
         return LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.text.available",[this._realCurrencyRewardAmount]);
      }
      
      public function get buttonLabel() : String
      {
         return LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.button.label.capital");
      }
      
      public function get buttonTooltip() : String
      {
         return LocaUtils.getString("rcl.tooltips.cinema","rcl.tooltips.cinema.button.play");
      }
      
      public function get polaroidText() : String
      {
         return LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.postit.videoCount",[this.maxViews - this._videosWatchedToday]);
      }
      
      public function get polaroidGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(!this.videoAvailable)
            {
               if(_loc2_)
               {
               }
            }
            return new BriskDynaVo("gui_popups_rewardLayer","polaroid_cinema_available");
         }
         return new BriskDynaVo("gui_popups_rewardLayer","polaroid_cinema_unavailable");
      }
      
      private function get videoUnavailableReason() : uint
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(!this.videoAvailable)
            {
               if(_loc1_)
               {
                  §§push(this._videosWatchedToday);
                  if(!_loc2_)
                  {
                     if(§§pop() >= this.maxViews)
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     else
                     {
                        §§push(NO_VIDEOS_AVAILABLE_PROVIDER);
                     }
                  }
                  §§goto(addr65);
               }
               §§push(NO_VIDEOS_LEFT);
               if(!(_loc2_ && Boolean(this)))
               {
                  return §§pop();
               }
               addr65:
               return §§pop();
            }
         }
         return 0;
      }
      
      public function get availabilityTimer() : TimerBarComponentVo
      {
         return this._availabilityTimer;
      }
      
      public function get stepMarkerData() : StepMarkerVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:StepMarkerVo = new StepMarkerVo();
         if(!_loc3_)
         {
            _loc1_.currentProgress = this._videosWatchedToday;
            if(_loc4_ || Boolean(_loc1_))
            {
               _loc1_.hasLastInterval = false;
            }
         }
         var _loc2_:int = 1;
         while(_loc2_ <= this.maxViews)
         {
            _loc1_.stepInactiveStyles.push("cinemaInactive");
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               _loc1_.stepActiveStyles.push("active");
               if(!_loc3_)
               {
                  _loc1_.progressSteps.push(_loc2_);
                  if(!_loc3_)
                  {
                     _loc2_++;
                     if(_loc3_ && _loc3_)
                     {
                        break;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
   }
}

