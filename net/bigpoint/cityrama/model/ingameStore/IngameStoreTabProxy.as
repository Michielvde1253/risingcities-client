package net.bigpoint.cityrama.model.ingameStore
{
   import mx.collections.ArrayCollection;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class IngameStoreTabProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "IngameStoreTabProxy";
      
      public static const ARCHITECT_TAB_INDEX:int = 0;
      
      public static const IMPROVEMENT_TAB_INDEX:int = 1;
      
      public static const BOOSTERPACK_TAB_INDEX:int = 2;
      
      private static const IMPROVEMENT_STYLE:String = "hipStore";
      
      private static const BOOSTER_STYLE:String = "boosterPackStore";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "IngameStoreTabProxy";
         if(_loc2_ || _loc1_)
         {
            ARCHITECT_TAB_INDEX = 0;
            if(_loc1_)
            {
            }
         }
         IMPROVEMENT_TAB_INDEX = 1;
         if(!_loc1_)
         {
            BOOSTERPACK_TAB_INDEX = 2;
            if(_loc2_ || IngameStoreTabProxy)
            {
            }
            §§goto(addr83);
         }
         §§goto(addr80);
      }
      
      private static const ARCHITECT_STYLE:String = "architectBookStore";
      
      if(!(_loc1_ && _loc1_))
      {
         IMPROVEMENT_STYLE = "hipStore";
         if(_loc2_ || _loc1_)
         {
            addr80:
            BOOSTER_STYLE = "boosterPackStore";
            §§goto(addr83);
         }
      }
      addr83:
      
      private var _tabs:ArrayCollection;
      
      private var _currentIndex:int = -1;
      
      private var _lastViewedIndex:int = 0;
      
      public function IngameStoreTabProxy(param1:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(NAME,param1);
            if(_loc3_)
            {
            }
            §§goto(addr25);
         }
         this._tabs = new ArrayCollection();
         addr25:
         var _loc2_:TabsVo = new TabsVo();
         if(_loc3_)
         {
            _loc2_.styleName = ARCHITECT_STYLE;
            if(_loc3_ || Boolean(param1))
            {
               _loc2_.tabLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.architect"),String("rcl.booklayer.architect.title"));
               if(_loc3_ || Boolean(param1))
               {
                  _loc2_.enabled = true;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr79:
               this._tabs.addItem(_loc2_);
            }
            _loc2_ = new TabsVo();
            §§goto(addr83);
         }
         _loc2_.hasNews = false;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr79);
         }
         addr83:
         if(_loc3_)
         {
            _loc2_.styleName = IMPROVEMENT_STYLE;
            if(_loc3_)
            {
               _loc2_.tabLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.hipStore"),String("rcl.booklayer.hipStore.tabName.capital"));
               if(_loc4_)
               {
               }
               addr119:
               _loc2_.hasNews = false;
               if(_loc4_)
               {
               }
               §§goto(addr128);
            }
            §§goto(addr124);
         }
         _loc2_.enabled = true;
         if(_loc3_)
         {
            §§goto(addr119);
         }
         addr124:
         this._tabs.addItem(_loc2_);
         addr128:
         _loc2_ = new TabsVo();
         if(_loc3_)
         {
            _loc2_.styleName = BOOSTER_STYLE;
            if(!_loc4_)
            {
               _loc2_.tabLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.boosterpackStore"),String("rcl.booklayer.boosterpackStore.title.capital"));
               if(_loc4_ && _loc3_)
               {
               }
               addr174:
               _loc2_.hasNews = false;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr188);
            }
            §§goto(addr184);
         }
         _loc2_.enabled = true;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr174);
         }
         addr184:
         this._tabs.addItem(_loc2_);
         addr188:
      }
      
      public function get tabs() : ArrayCollection
      {
         return this._tabs;
      }
      
      public function get currentIndex() : int
      {
         return this._currentIndex;
      }
      
      public function set currentIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._currentIndex = param1;
         }
      }
      
      public function get lastViewedIndex() : int
      {
         return this._lastViewedIndex;
      }
      
      public function set lastViewedIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._lastViewedIndex = param1;
         }
      }
   }
}

