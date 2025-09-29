package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.miniLayer.vo.EmergencyTimeUpMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class EmergencyTimeUpMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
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
      
      private var _1853377972emergencyFailImage:BriskImageDynaLib;
      
      private var _2086709339explanationLabel:LocaLabel;
      
      private var _3387378note:StickyNoteComponent;
      
      private var _1641788370okButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyTimeUpMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function EmergencyTimeUpMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 540;
                  if(_loc2_)
                  {
                     this.height = 313;
                     if(_loc1_)
                     {
                     }
                     §§goto(addr86);
                  }
               }
               addr73:
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._EmergencyTimeUpMiniLayer_Array1_c);
               if(_loc1_)
               {
               }
               §§goto(addr86);
            }
            this.addEventListener("creationComplete",this.___EmergencyTimeUpMiniLayer_MiniLayerWindow1_creationComplete);
            §§goto(addr86);
         }
         this.showAttentionSign = true;
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr73);
         }
         addr86:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr63);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               return;
            }
         }
         addr63:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._data));
               if(_loc1_ || _loc1_)
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc1_)
                           {
                           }
                        }
                        addr66:
                        §§push(this.emergencyFailImage);
                        if(_loc1_)
                        {
                           §§push(this._data);
                           if(!_loc2_)
                           {
                              §§push(§§pop().emergencySWFName);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§pop().dynaSWFFileName = §§pop();
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    addr97:
                                    §§push(this.emergencyFailImage);
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       §§push(this._data);
                                       if(_loc1_)
                                       {
                                       }
                                       addr131:
                                       §§pop().dynaBmpSourceName = §§pop().emergencyBmpName;
                                       if(_loc1_ || Boolean(this))
                                       {
                                          this.explanationLabel.text = this._data.explanationText;
                                          if(_loc2_ && _loc1_)
                                          {
                                          }
                                       }
                                    }
                                 }
                              }
                              addr118:
                              §§pop().dynaLibName = §§pop();
                              if(!(_loc2_ && _loc2_))
                              {
                                 addr126:
                                 §§push(this.emergencyFailImage);
                              }
                           }
                           §§push(§§pop().emergencyLibName);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§goto(addr118);
                           }
                        }
                        §§goto(addr131);
                        §§push(this._data);
                     }
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     this.title = this._data.title;
                     if(_loc1_)
                     {
                        §§goto(addr66);
                     }
                     §§goto(addr97);
                  }
                  §§goto(addr126);
               }
            }
            this.okButton.label = this._data.buttonLabel;
         }
      }
      
      public function setData(param1:EmergencyTimeUpMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr43);
         }
         this._isDirty = true;
         if(_loc3_)
         {
            this._data = param1;
            if(!_loc2_)
            {
               invalidateProperties();
            }
         }
         addr43:
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.note);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().topTape.setStyle("left",60);
               if(_loc2_)
               {
               }
               §§goto(addr44);
            }
            §§goto(addr40);
         }
         addr40:
         §§pop().topTape.setStyle("right",60);
         addr44:
         this.note;
      }
      
      private function onButtonClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            dispatchEvent(new Event("buttonClose",true));
         }
      }
      
      private function _EmergencyTimeUpMiniLayer_Array1_c() : Array
      {
         return [this._EmergencyTimeUpMiniLayer_HGroup1_c()];
      }
      
      private function _EmergencyTimeUpMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 90;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.gap = 25;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr87:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
               §§goto(addr97);
            }
            §§goto(addr78);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(this)))
         {
            addr78:
            _loc1_.mxmlContent = [this._EmergencyTimeUpMiniLayer_Group1_c(),this._EmergencyTimeUpMiniLayer_Group2_c()];
            if(!_loc3_)
            {
               §§goto(addr87);
            }
            §§goto(addr97);
         }
         addr97:
         _loc1_.document = this;
         addr100:
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._EmergencyTimeUpMiniLayer_BriskImageDynaLib1_c(),this._EmergencyTimeUpMiniLayer_BriskImageDynaLib2_i(),this._EmergencyTimeUpMiniLayer_BriskMCDynaLib1_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr60:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaLibName = "gui_popups_questPopup";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = 9;
            if(_loc3_ || _loc3_)
            {
               _loc1_.left = 10;
               if(_loc2_)
               {
               }
               addr84:
               BindingManager.executeBindings(this,"emergencyFailImage",this.emergencyFailImage);
               §§goto(addr90);
            }
            _loc1_.id = "emergencyFailImage";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr90:
            return _loc1_;
         }
         this.emergencyFailImage = _loc1_;
         if(_loc2_ && _loc2_)
         {
         }
         §§goto(addr84);
      }
      
      private function _EmergencyTimeUpMiniLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!_loc3_)
               {
                  _loc1_.top = -6;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr88:
               _loc1_.document = this;
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 80;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.height = 24;
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr88);
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 265;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._EmergencyTimeUpMiniLayer_VGroup1_c()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         _loc1_.document = this;
         addr51:
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.gap = 5;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr65);
            }
         }
         _loc1_.mxmlContent = [this._EmergencyTimeUpMiniLayer_Group3_c(),this._EmergencyTimeUpMiniLayer_Group4_c(),this._EmergencyTimeUpMiniLayer_MultistateButton1_i()];
         if(_loc3_ || _loc2_)
         {
            §§goto(addr65);
         }
         addr65:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 15;
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr40:
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._EmergencyTimeUpMiniLayer_StickyNoteComponent1_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_StickyNoteComponent1_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.width = 242;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 160;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr118);
            }
            addr97:
            _loc1_.document = this;
            if(_loc3_)
            {
               addr102:
               this.note = _loc1_;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr118);
            }
            BindingManager.executeBindings(this,"note",this.note);
            §§goto(addr118);
         }
         _loc1_.tapeTop = true;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._EmergencyTimeUpMiniLayer_Array7_c);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr118);
         }
         _loc1_.id = "note";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr97);
               }
               addr118:
               return _loc1_;
            }
            §§goto(addr102);
         }
         §§goto(addr97);
      }
      
      private function _EmergencyTimeUpMiniLayer_Array7_c() : Array
      {
         return [this._EmergencyTimeUpMiniLayer_BriskImageDynaLib3_c(),this._EmergencyTimeUpMiniLayer_VGroup2_c()];
      }
      
      private function _EmergencyTimeUpMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_demolish";
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr58);
         }
         _loc1_.top = -30;
         if(!(_loc3_ && Boolean(this)))
         {
            addr58:
            _loc1_.left = -15;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr68);
         }
         addr68:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyTimeUpMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.width = 200;
            if(_loc2_)
            {
               _loc1_.height = 150;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!_loc3_)
                     {
                        _loc1_.verticalCenter = -5;
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.horizontalCenter = 0;
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                        addr100:
                        _loc1_.document = this;
                     }
                  }
                  addr95:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr100);
                     }
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._EmergencyTimeUpMiniLayer_LocaLabel1_i()];
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr95);
         }
         §§goto(addr100);
      }
      
      private function _EmergencyTimeUpMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(_loc2_ || _loc2_)
            {
               _loc1_.maxWidth = 200;
               if(_loc2_)
               {
                  _loc1_.maxDisplayedLines = 6;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            addr68:
            _loc1_.document = this;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.id = "explanationLabel";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr83);
            }
            addr78:
            this.explanationLabel = _loc1_;
            if(!_loc3_)
            {
               addr83:
               BindingManager.executeBindings(this,"explanationLabel",this.explanationLabel);
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _EmergencyTimeUpMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.addEventListener("click",this.__okButton_click);
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "okButton";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr82);
                        }
                     }
                  }
               }
            }
            §§goto(addr76);
         }
         this.okButton = _loc1_;
         if(_loc3_)
         {
            addr76:
            BindingManager.executeBindings(this,"okButton",this.okButton);
            §§goto(addr82);
         }
         addr82:
         return _loc1_;
      }
      
      public function __okButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onButtonClick();
         }
      }
      
      public function ___EmergencyTimeUpMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyFailImage() : BriskImageDynaLib
      {
         return this._1853377972emergencyFailImage;
      }
      
      public function set emergencyFailImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1853377972emergencyFailImage;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1853377972emergencyFailImage = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyFailImage",_loc2_,param1));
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
      
      [Bindable(event="propertyChange")]
      public function get explanationLabel() : LocaLabel
      {
         return this._2086709339explanationLabel;
      }
      
      public function set explanationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2086709339explanationLabel;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2086709339explanationLabel = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"explanationLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get note() : StickyNoteComponent
      {
         return this._3387378note;
      }
      
      public function set note(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3387378note;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3387378note = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"note",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get okButton() : MultistateButton
      {
         return this._1641788370okButton;
      }
      
      public function set okButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1641788370okButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1641788370okButton = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
               }
            }
         }
         addr63:
      }
   }
}

