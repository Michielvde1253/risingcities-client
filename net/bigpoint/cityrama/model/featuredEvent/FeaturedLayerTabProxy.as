package net.bigpoint.cityrama.model.featuredEvent
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FeaturedLayerTabProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "FeaturedLayerTabProxy";
      
      public static const MYSTERY_TAB_INDEX:int = 1;
      
      private static const CITYWHEEL_STYLE:String = "cityWheel";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "FeaturedLayerTabProxy";
         if(_loc2_ && _loc2_)
         {
         }
         §§goto(addr67);
      }
      
      public static const CITYWHEEL_TAB_INDEX:int = 0;
      
      if(!(_loc2_ && _loc1_))
      {
         MYSTERY_TAB_INDEX = 1;
         if(_loc1_ || _loc1_)
         {
            CITYWHEEL_STYLE = "cityWheel";
            if(_loc2_)
            {
            }
         }
         §§goto(addr67);
      }
      
      private static const MYSTERY_STYLE:String = "mysteryBuilding";
      
      addr67:
      
      private var _tabs:ArrayCollection;
      
      private var _selectedIndex:int = -1;
      
      private var _fEP:FeaturedEventProxy;
      
      public function FeaturedLayerTabProxy(param1:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(NAME,param1);
            if(!_loc4_)
            {
               this._tabs = new ArrayCollection();
            }
         }
         var _loc2_:TabsVo = new TabsVo();
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            _loc2_.styleName = CITYWHEEL_STYLE;
            if(_loc3_ || Boolean(_loc2_))
            {
               _loc2_.tabLabel = LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.tabName.capital");
               if(_loc3_)
               {
               }
               addr81:
               this._tabs.addItem(_loc2_);
               §§goto(addr85);
            }
            _loc2_.enabled = true;
            if(_loc3_ || Boolean(param1))
            {
            }
            addr85:
            _loc2_ = new TabsVo();
            if(!_loc4_)
            {
               _loc2_.styleName = MYSTERY_STYLE;
               if(_loc3_)
               {
                  _loc2_.tabLabel = LocaUtils.getString("rcl.misc.featuredEvents","rcl.misc.featuredEvents.header.mystery.capital");
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     _loc2_.enabled = true;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr130);
                  }
               }
               _loc2_.hasNews = false;
               if(_loc3_)
               {
               }
               §§goto(addr130);
            }
            this._tabs.addItem(_loc2_);
            addr130:
            return;
         }
         _loc2_.hasNews = false;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr81);
      }
      
      public function get tabs() : ArrayCollection
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.checkEnable();
         }
         return this._tabs;
      }
      
      private function checkEnable() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:TabsVo = null;
         var _loc1_:String = "rcl.tooltips.featuredeventpopuptabs";
         var _loc3_:int = 0;
         for each(_loc2_ in this._tabs)
         {
            if(_loc6_ && Boolean(_loc3_))
            {
               continue;
            }
            §§push(_loc2_.styleName);
            if(_loc5_)
            {
               §§push(MYSTERY_STYLE);
               if(!_loc6_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_)
                     {
                        §§push(_loc2_);
                        §§push(this.featuredEventProxy.mysteryBuildingRunning);
                        if(_loc5_ || Boolean(_loc1_))
                        {
                           §§push(!§§pop());
                        }
                        §§pop().isLocked = §§pop();
                        if(_loc6_)
                        {
                        }
                        addr143:
                        §§push(_loc2_);
                        if(!_loc6_)
                        {
                           addr183:
                           if(!this.featuredEventProxy.cityWheelRunning)
                           {
                              §§push(LocaUtils.getString(_loc1_,_loc1_ + ".wheel.locked"));
                              if(!_loc6_)
                              {
                                 §§push(§§pop());
                              }
                           }
                           §§pop().tooltip = §§pop();
                           continue;
                        }
                        §§push(LocaUtils.getString(_loc1_,_loc1_ + ".wheel"));
                        if(_loc5_)
                        {
                           §§push(§§pop());
                           if(_loc6_ && Boolean(_loc3_))
                           {
                           }
                        }
                        §§goto(addr183);
                     }
                     §§push(_loc2_);
                     if(!_loc6_)
                     {
                        addr113:
                        if(!this.featuredEventProxy.mysteryBuildingRunning)
                        {
                           §§push(LocaUtils.getString(_loc1_,_loc1_ + ".mystery.locked"));
                           if(!(_loc6_ && Boolean(this)))
                           {
                              addr112:
                              §§push(§§pop());
                           }
                        }
                        §§pop().tooltip = §§pop();
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           continue;
                        }
                     }
                     §§push(LocaUtils.getString(_loc1_,_loc1_ + ".mystery"));
                     if(_loc5_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(_loc6_ && Boolean(_loc2_))
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr112);
                     }
                     §§goto(addr113);
                  }
                  else
                  {
                     §§push(_loc2_.styleName);
                  }
                  addr133:
                  §§push(_loc2_);
                  §§push(this.featuredEventProxy.cityWheelRunning);
                  if(_loc5_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().isLocked = §§pop();
                  if(!_loc5_)
                  {
                     continue;
                  }
                  §§goto(addr143);
               }
               addr125:
               if(§§pop() != §§pop())
               {
                  continue;
               }
               if(!(_loc5_ || Boolean(this)))
               {
                  continue;
               }
               §§goto(addr133);
            }
            §§goto(addr125);
            §§push(CITYWHEEL_STYLE);
         }
      }
      
      public function set tabs(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._tabs = param1;
         }
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._selectedIndex = param1;
         }
      }
      
      private function get featuredEventProxy() : FeaturedEventProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._fEP);
            if(_loc1_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     this._fEP = facade.retrieveProxy(FeaturedEventProxy.NAME) as FeaturedEventProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._fEP;
         return §§pop();
      }
   }
}

