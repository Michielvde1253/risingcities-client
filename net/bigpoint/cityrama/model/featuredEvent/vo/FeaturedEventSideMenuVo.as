package net.bigpoint.cityrama.model.featuredEvent.vo
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   
   public class FeaturedEventSideMenuVo
   {
      private var _featuredEvents:Vector.<FeaturedRunningEventVo>;
      
      private var _wheelRewardsWaiting:Boolean;
      
      private var _showNew:Boolean = false;
      
      public function FeaturedEventSideMenuVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      public function showSideMenu() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            addr84:
            §§push(this.wheelRewardsWaiting);
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(!§§pop())
                     {
                        if(_loc2_ || _loc1_)
                        {
                        }
                     }
                     §§goto(addr90);
                  }
                  addr81:
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr90);
               }
               §§pop();
               if(_loc2_ || Boolean(this))
               {
               }
               addr85:
               addr90:
               return §§pop();
               §§push(this._featuredEvents.length > 0);
            }
            §§pop();
            §§goto(addr85);
         }
         §§push(this._featuredEvents == null);
         if(_loc2_ || _loc1_)
         {
            §§push(!§§pop());
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         §§goto(addr81);
         §§push(§§pop());
      }
      
      public function get multipleEvents() : Boolean
      {
         return this._featuredEvents.length > 1;
      }
      
      public function get headerIcon() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(!this.multipleEvents)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            return new BriskDynaVo("gui_main_hud","featured_icon");
         }
         return this._featuredEvents[0].headerIcon;
      }
      
      public function get header() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(!this.multipleEvents)
            {
               if(!_loc1_)
               {
                  return this._featuredEvents[0].header;
               }
            }
         }
         return LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.header.multiple.capital");
      }
      
      public function get infoText() : String
      {
         return this._featuredEvents[0].infoText;
      }
      
      public function get timerVo() : TimerBarComponentVo
      {
         return this._featuredEvents[0].timerVo;
      }
      
      public function get multipleEventListData() : ArrayCollection
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:FeaturedRunningEventVo = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc2_ in this._featuredEvents)
         {
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               _loc2_.showDivider = true;
               if(!_loc6_)
               {
                  continue;
               }
            }
            _loc1_.addItem(_loc2_);
         }
         if(!_loc5_)
         {
            _loc2_.showDivider = false;
         }
         return _loc1_;
      }
      
      public function set featuredEvents(param1:Vector.<FeaturedRunningEventVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._featuredEvents = param1;
         }
      }
      
      public function set currentTimeStamp(param1:Number) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:FeaturedRunningEventVo = null;
         if(_loc5_)
         {
            §§goto(addr52);
         }
         §§push(this.wheelRewardsWaiting);
         if(_loc5_ || Boolean(_loc3_))
         {
            §§goto(addr51);
         }
         addr52:
         §§push(Boolean(this._featuredEvents));
         if(!(_loc6_ && Boolean(this)))
         {
            if(§§pop())
            {
               if(_loc5_)
               {
                  §§pop();
                  if(_loc5_)
                  {
                  }
                  §§goto(addr60);
               }
               addr51:
               §§push(!§§pop());
            }
         }
         if(§§pop())
         {
            §§goto(addr60);
         }
         addr60:
         for each(_loc2_ in this._featuredEvents)
         {
            if(_loc5_)
            {
               _loc2_.timerVo.currentTime = param1;
            }
         }
      }
      
      public function get currentRunningEventType() : String
      {
         return this._featuredEvents[0].type;
      }
      
      public function get wheelRewardsWaiting() : Boolean
      {
         return this._wheelRewardsWaiting;
      }
      
      public function set wheelRewardsWaiting(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FeaturedRunningEventVo = null;
         if(_loc3_)
         {
            this._wheelRewardsWaiting = param1;
            if(_loc3_)
            {
               if(this._wheelRewardsWaiting)
               {
                  if(_loc4_)
                  {
                  }
                  addr41:
                  _loc2_ = new FeaturedRunningEventVo();
                  if(!_loc4_)
                  {
                     _loc2_.type = FeaturedRunningEventVo.FEATURED_WHEEL;
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
                  _loc2_.rewardsWaiting = true;
                  if(_loc3_ || param1)
                  {
                     this._featuredEvents.push(_loc2_);
                  }
               }
               return;
            }
         }
         this._featuredEvents = new Vector.<FeaturedRunningEventVo>();
         §§goto(addr41);
      }
      
      public function get showNew() : Boolean
      {
         return this._showNew;
      }
      
      public function set showNew(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._showNew = param1;
         }
      }
   }
}

