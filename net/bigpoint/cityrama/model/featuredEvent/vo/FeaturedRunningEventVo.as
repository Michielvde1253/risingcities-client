package net.bigpoint.cityrama.model.featuredEvent.vo
{
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   
   public class FeaturedRunningEventVo
   {
      public static const FEATURED_MYSTERY:String = "FEATURED_MYSTERY";
      
      public static const FEATURED_WHEEL:String = "FEATURED_WHEEL";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         FEATURED_MYSTERY = "FEATURED_MYSTERY";
         if(_loc1_ || _loc2_)
         {
            FEATURED_WHEEL = "FEATURED_WHEEL";
         }
      }
      
      private var _type:String;
      
      private var _timerVo:TimerBarComponentVo;
      
      private var _showDivider:Boolean;
      
      private var _rewardsWaiting:Boolean;
      
      public function FeaturedRunningEventVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      public function get headerIcon() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this.type;
         if(_loc3_ || Boolean(this))
         {
            §§push(FEATURED_MYSTERY);
            if(_loc3_ || Boolean(this))
            {
               §§push(_loc1_);
               if(!_loc2_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§push(0);
                        if(_loc2_ && Boolean(_loc1_))
                        {
                           addr96:
                        }
                     }
                     addr101:
                     switch(§§pop())
                     {
                        case 0:
                           return new BriskDynaVo("gui_main_hud","featured_icon_mystery");
                        case 1:
                           return new BriskDynaVo("gui_main_hud","featured_icon_wheel");
                        default:
                           return null;
                     }
                  }
                  else
                  {
                     §§push(FEATURED_WHEEL);
                  }
               }
               addr87:
               if(§§pop() !== §§pop())
               {
                  §§push(2);
               }
               §§goto(addr101);
            }
            §§goto(addr87);
            §§push(_loc1_);
         }
         §§push(1);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr96);
         }
         §§goto(addr101);
      }
      
      public function get header() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this.type);
         loop0:
         do
         {
            var _loc1_:* = §§pop();
            if(_loc3_)
            {
               §§push(FEATURED_MYSTERY);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(_loc1_);
                  if(_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                        addr110:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.header.mystery.capital"));
                              if(!_loc2_)
                              {
                                 return §§pop();
                              }
                              break loop0;
                           case 1:
                              break;
                           default:
                              return "";
                        }
                     }
                     else
                     {
                        §§push(FEATURED_WHEEL);
                     }
                     addr102:
                     §§push(1);
                     if(!_loc2_)
                     {
                        addr105:
                     }
                     §§goto(addr110);
                  }
                  addr101:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr102);
                  }
                  else
                  {
                     §§push(2);
                  }
                  §§goto(addr110);
               }
               §§goto(addr101);
               §§push(_loc1_);
            }
            §§push(0);
            if(_loc2_ && _loc3_)
            {
               §§goto(addr105);
            }
            §§goto(addr110);
            return LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.header.wheel.capital");
         }
         while(_loc2_ && _loc1_);
         
         return §§pop();
      }
      
      public function get infoText() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this.type);
         loop0:
         while(true)
         {
            var _loc1_:* = §§pop();
            if(!_loc3_)
            {
               §§push(FEATURED_MYSTERY);
               if(_loc2_ || _loc2_)
               {
                  §§push(_loc1_);
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr110);
                  }
                  §§goto(addr109);
               }
               addr109:
               if(§§pop() === §§pop())
               {
                  addr110:
                  if(§§pop() === §§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr123);
                  }
                  §§push(FEATURED_WHEEL);
                  §§push(1);
                  if(_loc2_ || _loc2_)
                  {
                     addr118:
                  }
                  §§goto(addr123);
               }
               else
               {
                  §§push(2);
               }
               addr123:
               switch(§§pop())
               {
                  case 0:
                     §§push(LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.infotext.mystery"));
                     if(_loc2_)
                     {
                        return §§pop();
                     }
                     break loop0;
                  case 1:
                     if(this._rewardsWaiting)
                     {
                        if(!_loc2_)
                        {
                           break;
                        }
                        §§push(LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.infotext.wheel.rewards"));
                        if(_loc2_)
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        §§push(LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.infotext.wheel"));
                        if(!_loc3_)
                        {
                           break loop0;
                        }
                     }
                     break;
               }
               return "";
               §§push(_loc1_);
            }
            §§push(0);
            if(!(_loc2_ || _loc2_))
            {
               §§goto(addr118);
            }
            §§goto(addr123);
         }
         return §§pop();
      }
      
      public function get timerVo() : TimerBarComponentVo
      {
         return this._timerVo;
      }
      
      public function get showDivider() : Boolean
      {
         return this._showDivider;
      }
      
      public function set showDivider(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._showDivider = param1;
         }
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function set type(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._type = param1;
         }
      }
      
      public function set timerVo(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._timerVo = param1;
         }
      }
      
      public function set rewardsWaiting(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._rewardsWaiting = param1;
         }
      }
   }
}

