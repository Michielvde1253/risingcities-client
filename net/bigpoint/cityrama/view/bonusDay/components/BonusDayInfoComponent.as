package net.bigpoint.cityrama.view.bonusDay.components
{
   import net.bigpoint.cityrama.model.bonusDay.vo.BonusDaySideMenuVo;
   import net.bigpoint.cityrama.view.bonusDay.skins.BonusDayInfoActiveSkin;
   import net.bigpoint.cityrama.view.bonusDay.skins.BonusDayInfoSkin;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.SlimProgressBarTimer;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class BonusDayInfoComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         _skinParts = {
            "progressTimerSlim":false,
            "progressTimer":false
         };
      }
      
      public var progressTimer:TimerBarComponent;
      
      public var progressTimerSlim:SlimProgressBarTimer;
      
      private var _data:BonusDaySideMenuVo;
      
      private var _isDirty:Boolean;
      
      public function BonusDayInfoComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponentVo = null;
         if(!(_loc2_ && _loc2_))
         {
            super.commitProperties();
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr55);
         }
         §§push(Boolean(this._data));
         if(!(_loc2_ && _loc3_))
         {
            if(§§pop())
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr55);
         }
         §§pop();
         if(_loc3_)
         {
            addr55:
            §§push(this._isDirty);
            if(_loc3_)
            {
               §§push(§§pop());
            }
            if(§§pop())
            {
               addr56:
               _loc1_ = new TimerBarComponentVo();
               if(!_loc2_)
               {
                  _loc1_.startTime = this._data.startTime;
                  if(_loc3_)
                  {
                     _loc1_.cycleLength = this._data.duration;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§push(_loc1_);
                  §§push(this._data.startTime);
                  if(_loc3_)
                  {
                     §§push(§§pop() + this._data.duration);
                  }
                  §§pop().targetTime = §§pop();
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.currentTime = this._data.currentTimeStamp;
                     if(!_loc2_)
                     {
                        §§push(this.progressTimerSlim);
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(this.progressTimerSlim);
                              }
                           }
                        }
                        §§pop().data = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§push(this.progressTimer);
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr147:
                  §§pop().data = _loc1_;
               }
               §§goto(addr147);
               §§push(this.progressTimer);
            }
            return;
         }
         §§goto(addr56);
      }
      
      public function set data(param1:BonusDaySideMenuVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(!_loc2_)
            {
               §§goto(addr87);
            }
            if(!§§pop())
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            else
            {
               setStyle("skinClass",BonusDayInfoActiveSkin);
            }
            §§goto(addr87);
         }
         setStyle("skinClass",BonusDayInfoSkin);
         if(_loc2_)
         {
         }
         addr87:
         if(!§§pop())
         {
            if(!(_loc2_ && Boolean(this)))
            {
               this._data = param1;
               if(!_loc2_)
               {
                  this._isDirty = true;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            §§push(this._data.bonusDayActivated);
         }
      }
   }
}

