package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.residentialBook.vo.ResidentialNeedVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.NeedItemComponent;
   import spark.skins.SparkSkin;
   
   public class NeedSkinBorderlessActive extends SparkSkin implements IStateClient2
   {
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:NeedItemComponent;
      
      public function NeedSkinBorderlessActive()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
                  this.mxmlContent = [this._NeedSkinBorderlessActive_BriskImageDynaLib1_c(),this._NeedSkinBorderlessActive_BriskImageDynaLib2_i(),this._NeedSkinBorderlessActive_BriskImageDynaLib3_c()];
                  if(_loc1_ || _loc1_)
                  {
                  }
                  addr80:
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
                  §§goto(addr97);
               }
            }
            this.currentState = "normal";
            if(_loc2_)
            {
            }
            addr97:
            return;
         }
         this.addEventListener("creationComplete",this.___NeedSkinBorderlessActive_SparkSkin1_creationComplete);
         if(_loc1_)
         {
         }
         §§goto(addr80);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentialNeedVo = null;
         if(_loc3_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this.hostComponent);
               if(_loc3_ || _loc2_)
               {
                  if(!§§pop().data)
                  {
                  }
                  §§goto(addr74);
               }
               _loc1_ = §§pop().data;
               addr43:
               if(_loc3_)
               {
                  §§push(this.icon);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§pop().dynaLibName = _loc1_.assetLibName;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr74);
                  }
                  §§goto(addr71);
               }
               addr71:
               §§pop().dynaBmpSourceName = _loc1_.assetImageName;
               addr74:
               return;
               §§push(this.icon);
            }
         }
         §§goto(addr43);
         §§push(this.hostComponent);
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ResidentialNeedVo = null;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(this.hostComponent);
            if(!_loc3_)
            {
               if(!§§pop().data)
               {
               }
               §§goto(addr70);
            }
            _loc2_ = §§pop().data;
            addr39:
            if(_loc4_)
            {
               §§push(this.icon);
               if(!_loc3_)
               {
                  §§pop().dynaLibName = _loc2_.assetLibName;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr70);
               }
               §§goto(addr67);
            }
            addr67:
            §§pop().dynaBmpSourceName = _loc2_.assetImageName;
            addr70:
            return;
            §§push(this.icon);
         }
         §§goto(addr39);
         §§push(this.hostComponent);
      }
      
      private function _NeedSkinBorderlessActive_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "needframe_bg_green";
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr81);
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _NeedSkinBorderlessActive_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.maxWidth = 60;
            if(_loc3_)
            {
               _loc1_.maxHeight = 52;
               if(!_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.maintainAspectRation = true;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.smoothing = true;
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.horizontalCenter = 0;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr99:
                  this.icon = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     addr109:
                     BindingManager.executeBindings(this,"icon",this.icon);
                  }
               }
               addr77:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr82:
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr109);
               }
               §§goto(addr99);
            }
            return _loc1_;
         }
         _loc1_.id = "icon";
         if(!_loc2_)
         {
            §§goto(addr77);
         }
         §§goto(addr82);
      }
      
      private function _NeedSkinBorderlessActive_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_green";
               if(!_loc3_)
               {
                  _loc1_.top = 0;
                  if(_loc3_)
                  {
                  }
                  addr56:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr64);
               }
               §§goto(addr61);
            }
         }
         _loc1_.right = 0;
         if(_loc2_)
         {
            §§goto(addr56);
         }
         addr61:
         _loc1_.document = this;
         addr64:
         return _loc1_;
      }
      
      public function ___NeedSkinBorderlessActive_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._3226745icon = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : NeedItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:NeedItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

