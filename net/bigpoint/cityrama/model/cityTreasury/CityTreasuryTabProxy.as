package net.bigpoint.cityrama.model.cityTreasury
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CityTreasuryTabProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "CityTreasuryTabProxy";
      
      public static const CURRENCY_TAB_INDEX:int = 0;
      
      public static const GOODS_TAB_INDEX:int = 1;
      
      public static const PACKS_TAB_INDEX:int = 2;
      
      public static const SPECIALS_TAB_INDEX:int = 3;
      
      private static const CURRENCY_STYLE:String = "currency";
      
      private static const GOODS_STYLE:String = "goods";
      
      private static const SPECIALS_STYLE:String = "special";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "CityTreasuryTabProxy";
         if(_loc2_)
         {
            CURRENCY_TAB_INDEX = 0;
            if(!_loc1_)
            {
               GOODS_TAB_INDEX = 1;
               if(_loc2_)
               {
                  PACKS_TAB_INDEX = 2;
                  if(_loc1_ && CityTreasuryTabProxy)
                  {
                  }
                  addr63:
                  CURRENCY_STYLE = "currency";
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
            }
            GOODS_STYLE = "goods";
            if(_loc1_ && _loc2_)
            {
            }
            addr95:
            SPECIALS_STYLE = "special";
            §§goto(addr98);
         }
         SPECIALS_TAB_INDEX = 3;
         if(_loc2_ || CityTreasuryTabProxy)
         {
            §§goto(addr63);
         }
         addr98:
         return;
      }
      
      private static const PACKS_STYLE:String = "packs";
      
      if(_loc2_)
      {
      }
      §§goto(addr95);
      
      private var _tabs:ArrayCollection;
      
      private var _currentTabIndex:int = -1;
      
      public function CityTreasuryTabProxy(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super(NAME,param1);
         }
      }
      
      private function createTabs() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:CityTreasuryProxy = null;
         var _loc2_:* = null;
         if(_loc4_ || Boolean(_loc1_))
         {
            this._tabs = new ArrayCollection();
            if(_loc4_ || Boolean(this))
            {
               if(facade.hasProxy(CityTreasuryProxy.NAME))
               {
               }
               addr50:
               var _loc3_:TabsVo = new TabsVo();
               if(!_loc5_)
               {
                  _loc3_.styleName = CURRENCY_STYLE;
                  if(_loc4_)
                  {
                     _loc3_.tabLabel = LocaUtils.getString("rcl.booklayer.treasurynew","rcl.booklayer.treasurynew.tabs.currency.capital");
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        _loc3_.enabled = true;
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           _loc3_.hasNews = false;
                           if(_loc4_)
                           {
                              if(_loc1_)
                              {
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                 }
                              }
                              addr132:
                              this._tabs.addItem(_loc3_);
                           }
                           §§push(_loc1_.getIcon(CityTreasuryTabProxy.CURRENCY_TAB_INDEX));
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(_loc4_)
                              {
                              }
                              addr116:
                              if(§§pop() != null)
                              {
                                 if(_loc5_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                              §§goto(addr132);
                           }
                           _loc2_ = §§pop();
                           if(!_loc5_)
                           {
                              §§goto(addr116);
                              §§push(_loc2_);
                           }
                           §§goto(addr132);
                        }
                     }
                  }
                  addr136:
                  _loc3_ = new TabsVo();
                  if(!(_loc5_ && Boolean(this)))
                  {
                     _loc3_.styleName = GOODS_STYLE;
                     if(!_loc5_)
                     {
                        _loc3_.tabLabel = LocaUtils.getString("rcl.booklayer.treasurynew","rcl.booklayer.treasurynew.tabs.goodrebuy.capital");
                        if(_loc5_ && Boolean(_loc1_))
                        {
                        }
                     }
                     _loc3_.enabled = true;
                     if(!_loc5_)
                     {
                        _loc3_.hasNews = false;
                        if(!_loc5_)
                        {
                           if(_loc1_)
                           {
                              if(!(_loc5_ && Boolean(_loc1_)))
                              {
                                 §§push(_loc1_.getIcon(CityTreasuryTabProxy.GOODS_TAB_INDEX));
                                 if(_loc4_)
                                 {
                                    §§push(§§pop());
                                    if(_loc4_ || Boolean(this))
                                    {
                                       _loc2_ = §§pop();
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                 }
                                 addr209:
                                 if(§§pop() != null)
                                 {
                                    if(_loc4_ || Boolean(this))
                                    {
                                    }
                                 }
                              }
                           }
                           addr225:
                           this._tabs.addItem(_loc3_);
                        }
                        addr229:
                        _loc3_ = new TabsVo();
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           _loc3_.styleName = PACKS_STYLE;
                           if(_loc4_)
                           {
                              _loc3_.tabLabel = LocaUtils.getString("rcl.booklayer.treasurynew","rcl.booklayer.treasurynew.tabs.packages.capital");
                              if(!_loc5_)
                              {
                                 _loc3_.enabled = true;
                                 if(!_loc5_)
                                 {
                                    _loc3_.hasNews = false;
                                    if(_loc4_)
                                    {
                                       if(_loc1_)
                                       {
                                          if(_loc5_)
                                          {
                                          }
                                          addr294:
                                          if(_loc2_ != null)
                                          {
                                             if(_loc5_)
                                             {
                                             }
                                             addr315:
                                             _loc3_ = new TabsVo();
                                             if(!_loc5_)
                                             {
                                                _loc3_.styleName = SPECIALS_STYLE;
                                                if(_loc4_ || Boolean(_loc2_))
                                                {
                                                   _loc3_.tabLabel = LocaUtils.getString("rcl.booklayer.treasurynew","rcl.booklayer.treasurynew.tabs.special.capital");
                                                   if(_loc4_)
                                                   {
                                                      _loc3_.enabled = true;
                                                      if(!(_loc5_ && Boolean(_loc3_)))
                                                      {
                                                         _loc3_.hasNews = false;
                                                         if(_loc4_ || Boolean(this))
                                                         {
                                                            if(_loc1_)
                                                            {
                                                               if(_loc5_ && Boolean(_loc2_))
                                                               {
                                                               }
                                                            }
                                                            addr404:
                                                            this._tabs.addItem(_loc3_);
                                                         }
                                                      }
                                                      addr397:
                                                      _loc3_.icon = _loc2_ + "_small";
                                                      if(_loc4_)
                                                      {
                                                         §§goto(addr404);
                                                      }
                                                   }
                                                }
                                                §§goto(addr408);
                                             }
                                             §§push(_loc1_.getIcon(CityTreasuryTabProxy.SPECIALS_TAB_INDEX));
                                             if(!(_loc5_ && Boolean(_loc1_)))
                                             {
                                                §§push(§§pop());
                                                if(_loc4_)
                                                {
                                                   _loc2_ = §§pop();
                                                   if(_loc4_)
                                                   {
                                                      §§push(_loc2_);
                                                   }
                                                   §§goto(addr404);
                                                }
                                             }
                                             if(§§pop() != null)
                                             {
                                                if(_loc4_)
                                                {
                                                   §§goto(addr397);
                                                }
                                                addr408:
                                                return;
                                             }
                                             §§goto(addr404);
                                          }
                                       }
                                       addr311:
                                       this._tabs.addItem(_loc3_);
                                       §§goto(addr315);
                                    }
                                 }
                              }
                           }
                           §§push(_loc1_.getIcon(CityTreasuryTabProxy.PACKS_TAB_INDEX));
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop());
                              if(_loc4_ || Boolean(_loc3_))
                              {
                                 _loc2_ = §§pop();
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr294);
                                 }
                              }
                           }
                           §§goto(addr294);
                        }
                        _loc3_.icon = _loc2_ + "_small";
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§goto(addr311);
                        }
                        §§goto(addr315);
                     }
                     §§goto(addr209);
                     §§push(_loc2_);
                  }
                  _loc3_.icon = _loc2_ + "_small";
                  if(_loc4_)
                  {
                     §§goto(addr225);
                  }
                  §§goto(addr229);
               }
               _loc3_.icon = _loc2_ + "_small";
               if(_loc4_)
               {
                  §§goto(addr132);
               }
               §§goto(addr136);
            }
         }
         _loc1_ = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         §§goto(addr50);
      }
      
      public function cleanTabs() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._tabs = null;
         }
      }
      
      public function get tabs() : ArrayCollection
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(this._tabs == null)
            {
               if(_loc1_ || Boolean(this))
               {
               }
            }
            §§goto(addr40);
         }
         this.createTabs();
         addr40:
         return this._tabs;
      }
      
      public function get currentTabIndex() : int
      {
         return this._currentTabIndex;
      }
      
      public function set currentTabIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._currentTabIndex = param1;
         }
      }
   }
}

