package net.bigpoint.cityrama.model.optionsMenu
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.optionsMenu.vo.OptionsMenuNavigationPointVo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class OptionsMenuProxy extends Proxy
   {
      public static const NAME:String = "OptionsMenuProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "OptionsMenuProxy";
      }
      
      private var _localStorageProxy:LocalStorageProxy;
      
      public function OptionsMenuProxy()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super(OptionsMenuProxy.NAME,new ArrayCollection());
            if(_loc2_)
            {
               this._localStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
               if(_loc1_ && _loc2_)
               {
               }
               this.menuItems.addItem(new OptionsMenuNavigationPointVo(OptionsMenuNavigationConstants.TOGGLE_SOUND,!OptionsGlobalVariables.getInstance().soundActive,true,false));
               §§goto(addr93);
            }
            this.menuItems.addItem(new OptionsMenuNavigationPointVo(OptionsMenuNavigationConstants.TOGGLE_BASES,this._localStorageProxy.isMainOptionSelected(OptionsMenuNavigationConstants.TOGGLE_BASES),true,false));
            if(_loc2_)
            {
               this.menuItems.addItem(new OptionsMenuNavigationPointVo(OptionsMenuNavigationConstants.TOGGLE_ZOOM,this._localStorageProxy.isMainOptionSelected(OptionsMenuNavigationConstants.TOGGLE_ZOOM),true,true));
               if(_loc1_ && _loc2_)
               {
               }
            }
            §§goto(addr120);
         }
         this.menuItems.addItem(new OptionsMenuNavigationPointVo(OptionsMenuNavigationConstants.TOGGLE_FULLSCREEN,false));
         if(!_loc1_)
         {
            addr93:
            if(!(_loc1_ && _loc2_))
            {
               addr120:
               this.menuItems.addItem(new OptionsMenuNavigationPointVo(OptionsMenuNavigationConstants.TOGGLE_MUSIC,!OptionsGlobalVariables.getInstance().soundActive,true,false));
            }
            return;
         }
         §§goto(addr120);
      }
      
      public function getOptionNavigationPointByName(param1:String) : OptionsMenuNavigationPointVo
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:OptionsMenuNavigationPointVo = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.menuItems;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  break;
               }
               if(_loc2_.name == param1)
               {
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      public function buttonChanged(param1:String, param2:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:OptionsMenuNavigationPointVo = this.getOptionNavigationPointByName(param1);
         if(!(_loc4_ && param2))
         {
            if(_loc3_ != null)
            {
               if(!_loc4_)
               {
                  _loc3_.selected = param2;
                  if(_loc4_)
                  {
                  }
               }
            }
            this._localStorageProxy.flushMainOptions(param1,param2);
         }
      }
      
      public function get menuItems() : ArrayCollection
      {
         return super.data as ArrayCollection;
      }
   }
}

