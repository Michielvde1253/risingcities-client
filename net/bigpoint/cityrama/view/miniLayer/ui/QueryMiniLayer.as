package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.miniLayer.vo.QueryMiniLayerVo;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class QueryMiniLayer extends MiniLayerWindow
   {
      public static const CONFIRM_CLICKED:String = "CONFIRM_CLICKED";
      
      public static const DENY_CLICKED:String = "DENY_CLICKED";
      
      public static const ACCEPT_CLICKED:String = "ACCEPT_CLICKED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         CONFIRM_CLICKED = "CONFIRM_CLICKED";
         if(_loc2_)
         {
            DENY_CLICKED = "DENY_CLICKED";
            if(_loc2_)
            {
               ACCEPT_CLICKED = "ACCEPT_CLICKED";
               if(_loc1_ && QueryMiniLayer)
               {
               }
            }
         }
         §§goto(addr67);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "sparkle":false,
         "closeButton":false,
         "controlBarGroup":false,
         "attentionSign":false,
         "contentGroup":false,
         "titleDisplay":false
      };
      
      addr67:
      
      private var _1480909402acceptButton:MultistateButton;
      
      private var _1999277125acceptButtonGroup:HGroup;
      
      private var _236983790confirmButton:MultistateButton;
      
      private var _109729886denyButton:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _3321844line:BriskImageDynaLib;
      
      private var _273241018mainGroup:VGroup;
      
      private var _229684271selectButtonGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:QueryMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function QueryMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
            }
            addr72:
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._QueryMiniLayer_Array1_c);
            §§goto(addr78);
         }
         mx_internal::_document = this;
         if(_loc1_ || _loc2_)
         {
            this.width = 540;
            if(!_loc2_)
            {
               this.height = 313;
               if(!_loc2_)
               {
                  this.showAttentionSign = true;
                  if(_loc1_ || _loc1_)
                  {
                  }
                  addr78:
                  return;
               }
            }
         }
         §§goto(addr72);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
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
         if(_loc3_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._data);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(this._isDirty);
                              if(_loc3_)
                              {
                              }
                           }
                           addr84:
                           var _loc1_:*;
                           this.selectButtonGroup.visible = _loc1_ = this._data.showQueryButtons;
                           this.selectButtonGroup.includeInLayout = _loc1_;
                           if(_loc3_ || _loc3_)
                           {
                              this.acceptButtonGroup.visible = _loc1_ = !this._data.showQueryButtons;
                              this.acceptButtonGroup.includeInLayout = _loc1_;
                              addr234:
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(this._data);
                              }
                              this.acceptButton.toolTip = this._data.acceptBtnTooltip;
                           }
                        }
                        §§push(§§pop());
                        if(_loc2_)
                        {
                        }
                        addr135:
                        if(§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                           §§goto(addr234);
                        }
                        else
                        {
                           §§push(this.acceptButton);
                           if(_loc3_)
                           {
                              §§push(this._data);
                              if(!_loc2_)
                              {
                                 §§push(§§pop().acceptBtnLabel);
                                 if(_loc3_)
                                 {
                                    §§pop().label = §§pop();
                                    if(_loc3_)
                                    {
                                       §§goto(addr234);
                                    }
                                 }
                              }
                              §§goto(addr234);
                           }
                        }
                        §§goto(addr234);
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        this._isDirty = false;
                        if(!_loc2_)
                        {
                           title = this._data.title;
                           if(_loc3_ || _loc2_)
                           {
                              this.flavourText.text = this._data.layerText;
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              addr167:
                              this.confirmButton.toolTip = this._data.confirmBtnTooltip;
                              addr162:
                              if(_loc2_ && Boolean(this))
                              {
                              }
                           }
                           §§goto(addr234);
                        }
                        §§push(this.denyButton);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(this._data);
                           if(_loc3_)
                           {
                              §§push(§§pop().denyBtnLabel);
                              if(_loc3_)
                              {
                                 §§pop().label = §§pop();
                                 if(_loc3_ || _loc1_)
                                 {
                                    addr199:
                                    §§push(this.denyButton);
                                 }
                                 else
                                 {
                                    §§goto(addr234);
                                 }
                              }
                              addr204:
                              §§pop().toolTip = §§pop();
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                           addr203:
                           §§goto(addr204);
                           §§push(§§pop().denyBtnTooltip);
                        }
                        §§goto(addr203);
                        §§push(this._data);
                     }
                     §§goto(addr84);
                  }
               }
               §§goto(addr135);
               §§push(§§pop().showQueryButtons);
            }
            §§push(this.confirmButton);
            if(!_loc2_)
            {
               §§push(this._data);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(§§pop().confirmBtnLabel);
                  if(_loc3_)
                  {
                     §§pop().label = §§pop();
                     if(_loc3_)
                     {
                        §§goto(addr162);
                     }
                     §§goto(addr199);
                  }
               }
            }
            §§goto(addr167);
         }
      }
      
      private function handleButtonClicked(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            if(param1.currentTarget is MultistateButton)
            {
               if(_loc3_)
               {
               }
               var _loc2_:* = param1.currentTarget;
               if(!_loc4_)
               {
                  if(this.confirmButton === _loc2_)
                  {
                     if(_loc4_)
                     {
                        addr114:
                        §§push(1);
                        if(_loc4_ && Boolean(this))
                        {
                           addr130:
                        }
                     }
                  }
                  else
                  {
                     if(this.denyButton === _loc2_)
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr114);
                        }
                     }
                     else if(this.acceptButton !== _loc2_)
                     {
                        §§push(3);
                     }
                     §§push(2);
                     if(!_loc4_)
                     {
                        §§goto(addr130);
                     }
                  }
                  addr135:
                  switch(§§pop())
                  {
                     case 0:
                        dispatchEvent(new Event(CONFIRM_CLICKED,true));
                        if(!(_loc4_ && Boolean(this)))
                        {
                           break;
                        }
                        addr56:
                        break;
                     case 1:
                        dispatchEvent(new Event(DENY_CLICKED,true));
                        if(!_loc3_)
                        {
                           addr78:
                           break;
                        }
                        §§goto(addr56);
                        break;
                     case 2:
                        dispatchEvent(new Event(ACCEPT_CLICKED,true));
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr78);
                        }
                  }
               }
               §§push(0);
               if(_loc3_)
               {
               }
               §§goto(addr135);
               addr31:
            }
            return;
         }
         StaticSoundDelegate.playSound(StaticSoundDelegate.BUTTON_CLICK);
         §§goto(addr31);
      }
      
      public function set data(param1:QueryMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._data = param1;
                  if(!_loc2_)
                  {
                     this._isDirty = true;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr65);
         }
         invalidateProperties();
         addr65:
      }
      
      private function _QueryMiniLayer_Array1_c() : Array
      {
         return [this._QueryMiniLayer_VGroup1_i()];
      }
      
      private function _QueryMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.paddingTop = 45;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.paddingBottom = 45;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._QueryMiniLayer_LocaLabel1_i(),this._QueryMiniLayer_BriskImageDynaLib1_i(),this._QueryMiniLayer_Group1_c(),this._QueryMiniLayer_HGroup1_i(),this._QueryMiniLayer_HGroup2_i()];
                        if(_loc2_)
                        {
                        }
                        addr103:
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr113:
                           this.mainGroup = _loc1_;
                           if(!_loc3_)
                           {
                              addr118:
                              BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
                           }
                        }
                     }
                  }
               }
               _loc1_.id = "mainGroup";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr103);
            }
            §§goto(addr118);
         }
         §§goto(addr113);
      }
      
      private function _QueryMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.height = 66;
            if(_loc2_ || _loc3_)
            {
            }
            _loc1_.styleName = "miniLayerFlavourText";
            §§goto(addr34);
         }
         _loc1_.percentWidth = 90;
         if(_loc2_)
         {
            addr34:
            if(!_loc3_)
            {
               _loc1_.id = "flavourText";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr68:
                        _loc1_.document = this;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  this.flavourText = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"flavourText",this.flavourText);
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _QueryMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "head_line_long";
               if(!_loc2_)
               {
                  _loc1_.id = "line";
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr64);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr64);
               }
               addr64:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
         }
         this.line = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr79:
            BindingManager.executeBindings(this,"line",this.line);
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _QueryMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.height = 28;
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _QueryMiniLayer_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 30;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.includeInLayout = false;
         if(_loc3_ || _loc2_)
         {
            _loc1_.visible = false;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._QueryMiniLayer_MultistateButton1_i(),this._QueryMiniLayer_MultistateButton2_i()];
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "selectButtonGroup";
                  if(_loc3_)
                  {
                     addr81:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                           §§goto(addr119);
                        }
                     }
                     this.selectButtonGroup = _loc1_;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr113:
                        BindingManager.executeBindings(this,"selectButtonGroup",this.selectButtonGroup);
                     }
                     §§goto(addr119);
                  }
               }
            }
            addr119:
            return _loc1_;
         }
         §§goto(addr113);
      }
      
      private function _QueryMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 204;
            if(_loc2_ || _loc2_)
            {
               _loc1_.imageNameLeft = "icon_check";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.styleName = "confirm";
               if(_loc2_)
               {
                  _loc1_.addEventListener("click",this.__confirmButton_click);
                  if(!_loc3_)
                  {
                     _loc1_.id = "confirmButton";
                     if(_loc2_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        addr100:
                        this.confirmButton = _loc1_;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr116);
                  }
               }
            }
            §§goto(addr110);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr100);
         }
         addr110:
         BindingManager.executeBindings(this,"confirmButton",this.confirmButton);
         addr116:
         return _loc1_;
      }
      
      public function __confirmButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleButtonClicked(param1);
         }
      }
      
      private function _QueryMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 204;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.imageNameLeft = "icon_cancel";
               if(_loc3_)
               {
                  _loc1_.styleName = "abort";
                  if(_loc3_)
                  {
                  }
                  addr62:
                  _loc1_.addEventListener("click",this.__denyButton_click);
                  if(_loc3_ || _loc2_)
                  {
                     addr74:
                     _loc1_.id = "denyButton";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               this.denyButton = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"denyButton",this.denyButton);
               }
            }
            _loc1_.libNameLeft = "gui_popups_miniLayer";
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr62);
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      public function __denyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.handleButtonClicked(param1);
         }
      }
      
      private function _QueryMiniLayer_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.visible = false;
         if(_loc3_)
         {
            addr42:
            _loc1_.mxmlContent = [this._QueryMiniLayer_MultistateButton3_i()];
            if(!_loc2_)
            {
               addr49:
               _loc1_.id = "acceptButtonGroup";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr81);
            }
            this.acceptButtonGroup = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr81);
            }
            addr81:
            BindingManager.executeBindings(this,"acceptButtonGroup",this.acceptButtonGroup);
            return _loc1_;
         }
         §§goto(addr49);
      }
      
      private function _QueryMiniLayer_MultistateButton3_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 204;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.addEventListener("click",this.__acceptButton_click);
               if(_loc3_)
               {
                  _loc1_.id = "acceptButton";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr71:
                  this.acceptButton = _loc1_;
                  if(!_loc2_)
                  {
                     addr76:
                     BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr71);
            }
            §§goto(addr76);
         }
         return _loc1_;
      }
      
      public function __acceptButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.handleButtonClicked(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1480909402acceptButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1480909402acceptButton = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButtonGroup() : HGroup
      {
         return this._1999277125acceptButtonGroup;
      }
      
      public function set acceptButtonGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1999277125acceptButtonGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1999277125acceptButtonGroup = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButtonGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get confirmButton() : MultistateButton
      {
         return this._236983790confirmButton;
      }
      
      public function set confirmButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._236983790confirmButton;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this._236983790confirmButton = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"confirmButton",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get denyButton() : MultistateButton
      {
         return this._109729886denyButton;
      }
      
      public function set denyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._109729886denyButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._109729886denyButton = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"denyButton",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._800887486flavourText = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get line() : BriskImageDynaLib
      {
         return this._3321844line;
      }
      
      public function set line(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3321844line;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._3321844line = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"line",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get selectButtonGroup() : HGroup
      {
         return this._229684271selectButtonGroup;
      }
      
      public function set selectButtonGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._229684271selectButtonGroup;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._229684271selectButtonGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"selectButtonGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
   }
}

