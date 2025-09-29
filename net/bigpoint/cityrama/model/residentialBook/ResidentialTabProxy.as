package net.bigpoint.cityrama.model.residentialBook
{
   import mx.collections.ArrayCollection;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ResidentialTabProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ResidentialTabProxy";
      
      public static const OVERVIEW_TAB_INDEX:int = 0;
      
      public static const HIP_TAB_INDEX:int = 1;
      
      private static const OVERVIEW_STYLE:String = "residentialOverview";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ResidentialTabProxy";
         if(!_loc1_)
         {
            OVERVIEW_TAB_INDEX = 0;
            if(!_loc1_)
            {
               HIP_TAB_INDEX = 1;
               if(!(_loc1_ && ResidentialTabProxy))
               {
                  OVERVIEW_STYLE = "residentialOverview";
                  if(_loc1_ && ResidentialTabProxy)
                  {
                  }
               }
               §§goto(addr63);
            }
         }
      }
      
      private static const HIP_STYLE:String = "residentialHIP";
      
      addr63:
      
      private var _tabs:ArrayCollection;
      
      private var _currentIndex:int;
      
      private var _currentResidential:ResidentialFieldObjectVo;
      
      public function ResidentialTabProxy(param1:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(NAME,param1);
            if(_loc4_ && _loc2_)
            {
            }
            §§goto(addr35);
         }
         this._tabs = new ArrayCollection();
         addr35:
         var _loc2_:TabsVo = new TabsVo();
         if(_loc3_)
         {
            _loc2_.styleName = OVERVIEW_STYLE;
            if(!(_loc4_ && _loc3_))
            {
               _loc2_.tabLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residential"),String("rcl.booklayer.residential.overview.title.capital"));
               if(_loc3_)
               {
                  _loc2_.enabled = true;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr85);
               }
            }
            §§goto(addr81);
         }
         _loc2_.hasNews = false;
         if(_loc3_)
         {
            addr81:
            this._tabs.addItem(_loc2_);
            §§goto(addr85);
         }
         addr85:
         _loc2_ = new TabsVo();
         if(_loc3_ || Boolean(param1))
         {
            _loc2_.styleName = HIP_STYLE;
            if(!(_loc4_ && _loc3_))
            {
               _loc2_.tabLabel = ResourceManager.getInstance().getString(String("rcl.booklayer.residential"),String("rcl.booklayer.residential.hip.title.capital"));
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr155);
         }
         _loc2_.enabled = true;
         if(_loc3_ || Boolean(_loc2_))
         {
            _loc2_.hasNews = false;
            if(_loc4_ && Boolean(_loc2_))
            {
            }
            §§goto(addr155);
         }
         this._tabs.addItem(_loc2_);
         addr155:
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
         if(!_loc3_)
         {
            this._currentIndex = param1;
         }
      }
      
      public function get currentResidential() : ResidentialFieldObjectVo
      {
         return this._currentResidential;
      }
      
      public function set currentResidential(param1:ResidentialFieldObjectVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._currentResidential = param1;
         }
      }
   }
}

