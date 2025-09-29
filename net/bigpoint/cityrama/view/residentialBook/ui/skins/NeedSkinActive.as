package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionNeedVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.NeedItemComponent;
   import spark.skins.SparkSkin;
   
   public class NeedSkinActive extends SparkSkin implements IStateClient2
   {
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:NeedItemComponent;
      
      public function NeedSkinActive()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc2_))
               {
                  this.mxmlContent = [this._NeedSkinActive_BriskImageDynaLib1_c(),this._NeedSkinActive_BriskImageDynaLib2_c(),this._NeedSkinActive_BriskImageDynaLib3_i(),this._NeedSkinActive_BriskImageDynaLib4_c()];
                  if(_loc1_ || _loc2_)
                  {
                     this.currentState = "normal";
                     if(!_loc2_)
                     {
                        this.addEventListener("creationComplete",this.___NeedSkinActive_SparkSkin1_creationComplete);
                        if(_loc1_ || _loc1_)
                        {
                        }
                     }
                  }
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr53);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc2_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr53:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.setIconData();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               this.setIconData();
               if(!(_loc1_ && _loc2_))
               {
                  this.icon.addEventListener(BriskImageDynaLibEvent.LOAD_COMPLETE,this.onLoadComplete);
               }
            }
         }
      }
      
      private function setIconData() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ProductionNeedVo = null;
         var _loc2_:ProductionNeedVo = null;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push(this.hostComponent);
            if(_loc3_)
            {
               §§push(§§pop().data is ProductionNeedVo);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr200);
                     }
                  }
                  else
                  {
                     §§push(this.hostComponent);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr123);
                     }
                  }
                  addr129:
                  _loc2_ = §§pop().data as ProductionNeedVo;
                  if(_loc3_ || Boolean(this))
                  {
                     if(_loc2_ != null)
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                        addr167:
                        §§push(this.icon);
                        if(!(_loc4_ && _loc3_))
                        {
                           addr199:
                           §§push(_loc2_.assetLibName);
                           if(!_loc4_)
                           {
                              addr187:
                              §§pop().dynaLibName = §§pop();
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 addr195:
                                 §§push(this.icon);
                              }
                           }
                           §§pop().dynaBmpSourceName = §§pop();
                        }
                        §§goto(addr199);
                        §§push(_loc2_.assetImageName);
                     }
                     §§goto(addr200);
                  }
                  §§push(this.icon);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(_loc2_.assetSWFName);
                     if(!_loc4_)
                     {
                        §§pop().dynaSWFFileName = §§pop();
                        if(!_loc4_)
                        {
                           §§goto(addr167);
                        }
                        §§goto(addr195);
                     }
                     §§goto(addr187);
                  }
                  §§goto(addr167);
               }
               if(!§§pop())
               {
               }
               §§goto(addr200);
            }
            _loc1_ = §§pop().data as ProductionNeedVo;
            if(_loc3_)
            {
               if(_loc1_ != null)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(this.icon);
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        addr112:
                        §§push(_loc1_.assetLibName);
                        if(_loc3_)
                        {
                           §§pop().dynaLibName = §§pop();
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(this.icon);
                              if(_loc3_)
                              {
                              }
                              addr110:
                              §§push(_loc1_.assetImageName);
                           }
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                     }
                     §§push(_loc1_.assetSWFName);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§pop().dynaSWFFileName = §§pop();
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr112);
                  }
               }
               addr200:
               §§push(this.hostComponent);
               if(!(_loc3_ || Boolean(_loc1_)))
               {
                  addr123:
                  §§push(§§pop().data is ProductionNeedVo);
               }
               return;
            }
            §§goto(addr110);
            §§push(this.icon);
         }
         §§goto(addr129);
         §§push(this.hostComponent);
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.icon.invalidateDisplayList();
         }
      }
      
      private function _NeedSkinActive_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "needframe_open";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr78);
            }
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _NeedSkinActive_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "needframe_bg_green";
               if(_loc2_)
               {
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _NeedSkinActive_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.maxWidth = 60;
                  if(!_loc2_)
                  {
                     _loc1_.maxHeight = 52;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.smoothing = true;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr120);
                  }
                  _loc1_.maintainAspectRation = true;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr99:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr120);
               }
               §§goto(addr104);
            }
         }
         _loc1_.id = "icon";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr99);
               }
               §§goto(addr114);
            }
         }
         addr104:
         this.icon = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr114:
            BindingManager.executeBindings(this,"icon",this.icon);
         }
         addr120:
         return _loc1_;
      }
      
      private function _NeedSkinActive_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.dynaBmpSourceName = "checkmark_green";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = -3;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr64:
               _loc1_.right = -8;
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr74:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      public function ___NeedSkinActive_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._3226745icon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
            }
         }
         addr63:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

