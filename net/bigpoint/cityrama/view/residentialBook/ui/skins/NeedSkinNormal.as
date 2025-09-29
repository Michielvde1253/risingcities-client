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
   import net.bigpoint.cityrama.model.residentialBook.vo.ResidentialNeedVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.NeedItemComponent;
   import spark.skins.SparkSkin;
   
   public class NeedSkinNormal extends SparkSkin implements IStateClient2
   {
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:NeedItemComponent;
      
      public function NeedSkinNormal()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
            }
            this.mxmlContent = [this._NeedSkinNormal_BriskImageDynaLib1_c(),this._NeedSkinNormal_BriskImageDynaLib2_c(),this._NeedSkinNormal_BriskImageDynaLib3_i(),this._NeedSkinNormal_BriskImageDynaLib4_c()];
            §§goto(addr34);
         }
         mx_internal::_document = this;
         if(!_loc1_)
         {
            addr34:
            if(!(_loc1_ && _loc1_))
            {
               this.currentState = "normal";
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr105);
            }
            this.addEventListener("creationComplete",this.___NeedSkinNormal_SparkSkin1_creationComplete);
            if(_loc2_ || _loc2_)
            {
               addr88:
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
            }
            addr105:
            return;
         }
         §§goto(addr88);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               §§goto(addr48);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.setIconData();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.commitProperties();
            if(_loc2_)
            {
            }
            §§goto(addr43);
         }
         this.setIconData();
         if(!_loc1_)
         {
            this.icon.addEventListener(BriskImageDynaLibEvent.LOAD_COMPLETE,this.onLoadComplete);
         }
         addr43:
      }
      
      private function setIconData() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ResidentialNeedVo = null;
         var _loc2_:ProductionNeedVo = null;
         if(!_loc4_)
         {
            §§push(this.hostComponent);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop().data is ResidentialNeedVo);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr167);
                     }
                  }
                  else
                  {
                     §§push(this.hostComponent);
                     if(!_loc4_)
                     {
                        §§goto(addr90);
                     }
                  }
                  addr96:
                  _loc2_ = §§pop().data as ProductionNeedVo;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(_loc2_ != null)
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                     §§goto(addr167);
                  }
                  §§push(this.icon);
                  if(!_loc4_)
                  {
                     §§push(_loc2_.assetSWFName);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§pop().dynaSWFFileName = §§pop();
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§push(this.icon);
                           if(!_loc4_)
                           {
                              §§push(_loc2_.assetLibName);
                              if(!_loc4_)
                              {
                                 §§pop().dynaLibName = §§pop();
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§push(this.icon);
                                 }
                              }
                           }
                        }
                        §§goto(addr167);
                     }
                     §§goto(addr166);
                  }
                  addr166:
                  §§pop().dynaBmpSourceName = §§pop();
                  addr167:
                  §§push(this.hostComponent);
                  if(_loc4_)
                  {
                     addr90:
                     §§push(§§pop().data is ProductionNeedVo);
                  }
                  return;
                  §§push(_loc2_.assetImageName);
               }
               if(!§§pop())
               {
               }
               §§goto(addr167);
            }
            _loc1_ = §§pop().data as ResidentialNeedVo;
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               if(_loc1_ != null)
               {
                  if(_loc4_)
                  {
                  }
                  addr82:
                  this.icon.dynaBmpSourceName = _loc1_.assetImageName;
                  addr80:
               }
               addr85:
               §§goto(addr167);
            }
            §§push(this.icon);
            if(!_loc4_)
            {
               §§pop().dynaLibName = _loc1_.assetLibName;
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr80);
               }
               §§goto(addr85);
            }
            §§goto(addr82);
         }
         §§goto(addr96);
         §§push(this.hostComponent);
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.icon.invalidateDisplayList();
         }
      }
      
      private function _NeedSkinNormal_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "needframe_open";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _NeedSkinNormal_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "needframe_bg_grey";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr76);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _NeedSkinNormal_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.maxWidth = 60;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.maxHeight = 52;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.smoothing = true;
                        if(_loc3_)
                        {
                           _loc1_.maintainAspectRation = true;
                           if(_loc3_ || Boolean(this))
                           {
                              _loc1_.id = "icon";
                              if(_loc3_)
                              {
                              }
                              addr99:
                              _loc1_.document = this;
                              if(!_loc2_)
                              {
                                 addr104:
                                 this.icon = _loc1_;
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr120);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr99);
               }
               §§goto(addr120);
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"icon",this.icon);
         addr120:
         return _loc1_;
      }
      
      private function _NeedSkinNormal_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.dynaBmpSourceName = "checkmark_gray";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.top = -3;
            if(!_loc3_)
            {
               _loc1_.right = -8;
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            §§goto(addr58);
         }
         addr58:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr63:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      public function ___NeedSkinNormal_SparkSkin1_creationComplete(param1:FlexEvent) : void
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._3226745icon = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
         addr67:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

