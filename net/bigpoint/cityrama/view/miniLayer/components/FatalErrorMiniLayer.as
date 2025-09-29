package net.bigpoint.cityrama.view.miniLayer.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class FatalErrorMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _skinParts = {
            "moveArea":false,
            "sparkle":false,
            "closeButton":false,
            "controlBarGroup":false,
            "attentionSign":false,
            "contentGroup":false,
            "titleDisplay":false
         };
      }
      
      private var _800887486flavourText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function FatalErrorMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr83);
         }
         mx_internal::_document = this;
         if(_loc1_ || Boolean(this))
         {
            this.width = 540;
            if(_loc2_)
            {
            }
            §§goto(addr77);
         }
         this.height = 313;
         if(!(_loc2_ && _loc2_))
         {
            this.showAttentionSign = true;
            if(!(_loc2_ && Boolean(this)))
            {
               addr77:
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._FatalErrorMiniLayer_Array1_c);
               §§goto(addr83);
            }
         }
         addr83:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr50);
         }
         addr50:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(_loc2_)
            {
               this.title = ResourceManager.getInstance().getString(String("rcl.errors"),String("rcl.errors.fatal.title"));
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr69);
            }
         }
         this.flavourText.text = ResourceManager.getInstance().getString(String("rcl.errors"),String("rcl.errors.fatal.text"));
         addr69:
      }
      
      private function _FatalErrorMiniLayer_Array1_c() : Array
      {
         return [this._FatalErrorMiniLayer_VGroup1_i()];
      }
      
      private function _FatalErrorMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 2;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.paddingTop = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc2_)
                        {
                           _loc1_.verticalAlign = "middle";
                           if(!(_loc3_ && _loc2_))
                           {
                              _loc1_.percentWidth = 100;
                              if(_loc2_ || _loc3_)
                              {
                                 _loc1_.percentHeight = 100;
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                 }
                              }
                              addr103:
                              _loc1_.id = "mainGroup";
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr140:
                  BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
                  §§goto(addr146);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr146:
                  return _loc1_;
               }
               addr130:
               this.mainGroup = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr140);
            }
            addr113:
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr130);
            }
            §§goto(addr140);
         }
         _loc1_.mxmlContent = [this._FatalErrorMiniLayer_HGroup1_c()];
         if(!_loc3_)
         {
            §§goto(addr103);
         }
         §§goto(addr113);
      }
      
      private function _FatalErrorMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            _loc1_.mxmlContent = [this._FatalErrorMiniLayer_Group1_c(),this._FatalErrorMiniLayer_Group2_c()];
            §§goto(addr42);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc3_))
         {
            addr42:
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            §§goto(addr76);
         }
         addr76:
         return _loc1_;
      }
      
      private function _FatalErrorMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr47);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            addr47:
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._FatalErrorMiniLayer_BriskImageDynaLib1_c()];
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  addr86:
                  _loc1_.document = this;
               }
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _FatalErrorMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "big_bug";
            if(_loc3_)
            {
            }
            _loc1_.horizontalCenter = 0;
            §§goto(addr46);
         }
         _loc1_.dynaLibName = "gui_popups_miniLayer";
         if(_loc2_ || Boolean(this))
         {
            addr46:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(!_loc3_)
               {
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            addr76:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _FatalErrorMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.right = 90;
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.mxmlContent = [this._FatalErrorMiniLayer_BriskImageDynaLib2_c(),this._FatalErrorMiniLayer_BriskMCDynaLib1_c(),this._FatalErrorMiniLayer_BriskImageDynaLib3_c(),this._FatalErrorMiniLayer_LocaLabel1_i()];
         if(_loc2_)
         {
            addr56:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr61:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _FatalErrorMiniLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quadrille_paper_small";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_residentialPopupNEW";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr66);
                  }
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _FatalErrorMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.top = -10;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_)
               {
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _FatalErrorMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_infield_gui_infolayer";
               if(!_loc3_)
               {
                  _loc1_.left = 0;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.top = -5;
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr76);
               }
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _FatalErrorMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.maxWidth = 200;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr92:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
                  addr114:
                  this.flavourText = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr125);
               }
               §§goto(addr119);
            }
            _loc1_.maxHeight = 200;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr114);
            }
            §§goto(addr92);
         }
         _loc1_.setStyle("textAlign","center");
         if(_loc2_)
         {
            _loc1_.id = "flavourText";
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr92);
            }
         }
         addr119:
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr125:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._800887486flavourText = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._273241018mainGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

