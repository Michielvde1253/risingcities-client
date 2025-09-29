package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.FieldInfoLayerHeaderVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class InfoLayerHeaderComponent extends Group implements IStateClient2
   {
      private var _15876775blueBar:BlueBarComponent;
      
      private var _1161933810headerGroup:Group;
      
      private var _1664780950layerIcon:BriskImageDynaLib;
      
      private var _58259577layerTitle:LocaLabel;
      
      private var _909318622statusLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:FieldInfoLayerHeaderVo;
      
      private var _dataIsDirty:Boolean;
      
      private var _titleLengthSet:Boolean;
      
      private var _iconSizeSet:Boolean;
      
      public function InfoLayerHeaderComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr33);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            addr33:
            this.percentWidth = 100;
            if(_loc1_)
            {
               addr45:
               this.mxmlContent = [this._InfoLayerHeaderComponent_VGroup1_c(),this._InfoLayerHeaderComponent_BriskImageDynaLib1_i()];
               if(_loc1_)
               {
               }
               §§goto(addr78);
            }
            this.currentState = "normal";
            if(!_loc2_)
            {
               this.addEventListener("removedFromStage",this.___InfoLayerHeaderComponent_Group1_removedFromStage);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr78);
               }
            }
            addr78:
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            return;
         }
         §§goto(addr45);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr28);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr28);
         }
         addr28:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:FieldInfoLayerHeaderVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc3_))
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr44);
         }
         this._dataIsDirty = true;
         addr44:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!(_loc1_ && _loc2_))
            {
               if(this._dataIsDirty)
               {
                  if(!_loc1_)
                  {
                     this._dataIsDirty = false;
                     if(!_loc1_)
                     {
                        this._titleLengthSet = false;
                        if(!(_loc1_ && Boolean(this)))
                        {
                           this._iconSizeSet = false;
                           if(!(_loc1_ && Boolean(this)))
                           {
                              if(this._data.preHeaderText)
                              {
                                 addr189:
                                 if(!_loc1_)
                                 {
                                    §§push(this.statusLabel);
                                    if(_loc2_)
                                    {
                                       §§pop().text = this._data.preHeaderText;
                                       if(_loc2_)
                                       {
                                       }
                                       addr233:
                                       §§push(this.layerIcon);
                                       if(!_loc1_)
                                       {
                                          addr249:
                                          §§push(this._data.icon_dynaLibName);
                                          if(!_loc1_)
                                          {
                                             addr242:
                                             §§pop().dynaLibName = §§pop();
                                             if(!_loc1_)
                                             {
                                                addr245:
                                                §§push(this.layerIcon);
                                             }
                                          }
                                          §§pop().addEventListener(§§pop(),this.layerIconSizeSet);
                                       }
                                       §§goto(addr249);
                                       §§push(BriskImageDynaLibEvent.SIZE_CHANGED);
                                    }
                                    else
                                    {
                                       addr123:
                                       §§push(false);
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr131:
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§push(this.statusLabel);
                                          }
                                          §§goto(addr245);
                                       }
                                    }
                                    addr142:
                                    §§pop().visible = §§pop();
                                    if(!_loc1_)
                                    {
                                       addr145:
                                       §§push(this.layerTitle);
                                       if(_loc2_)
                                       {
                                          addr171:
                                          §§push(this._data.headerText);
                                          if(_loc2_ || _loc2_)
                                          {
                                             §§pop().text = §§pop();
                                             if(!(_loc1_ && _loc2_))
                                             {
                                                §§push(this.layerTitle);
                                             }
                                          }
                                          §§pop().addEventListener(§§pop(),this.layerTitleLengthSet);
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr233);
                                       }
                                       §§goto(addr171);
                                       §§push(FlexEvent.UPDATE_COMPLETE);
                                    }
                                 }
                                 §§push(this.layerIcon);
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    §§pop().visible = false;
                                    if(!_loc1_)
                                    {
                                       §§push(this.layerIcon);
                                       if(!(_loc1_ && Boolean(this)))
                                       {
                                          addr211:
                                          §§push(this._data);
                                          if(_loc2_)
                                          {
                                             §§push(§§pop().icon_dynaBmpSourceName);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§pop().dynaBmpSourceName = §§pop();
                                                if(!_loc1_)
                                                {
                                                   §§goto(addr233);
                                                }
                                                §§goto(addr245);
                                             }
                                             §§goto(addr242);
                                          }
                                          §§goto(addr249);
                                       }
                                    }
                                 }
                                 §§goto(addr233);
                              }
                              else
                              {
                                 §§push(this.statusLabel);
                                 if(_loc2_)
                                 {
                                    §§goto(addr123);
                                 }
                              }
                              addr141:
                              §§goto(addr142);
                              §§push(false);
                           }
                        }
                        §§push(this.statusLabel);
                        if(_loc2_ || _loc1_)
                        {
                           §§push(true);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§pop().includeInLayout = §§pop();
                              if(!_loc1_)
                              {
                                 §§push(this.statusLabel);
                                 if(_loc1_ && Boolean(this))
                                 {
                                    §§goto(addr141);
                                 }
                                 §§goto(addr142);
                              }
                              §§goto(addr145);
                           }
                           else
                           {
                              §§goto(addr131);
                           }
                        }
                        §§push(true);
                        if(!_loc1_)
                        {
                           §§pop().visible = §§pop();
                           if(_loc1_ && _loc2_)
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr142);
                        }
                     }
                  }
               }
               §§goto(addr252);
            }
            §§push(this.layerIcon);
            if(_loc2_ || _loc1_)
            {
               §§pop().left = -5;
               if(!_loc1_)
               {
                  §§goto(addr189);
               }
               addr252:
               return;
            }
            §§goto(addr211);
         }
         §§goto(addr145);
      }
      
      private function layerTitleLengthSet(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.layerTitle);
            if(_loc2_ || _loc2_)
            {
               if(§§pop().width > 0)
               {
                  addr45:
                  if(!_loc3_)
                  {
                     §§push(this.layerTitle);
                  }
                  this._titleLengthSet = true;
                  if(_loc2_)
                  {
                  }
                  addr76:
                  §§push(this._iconSizeSet);
                  if(!_loc3_)
                  {
                     addr80:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        addr89:
                        this.checkForIconReposition();
                     }
                  }
               }
               §§push(this._titleLengthSet);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§pop();
                           if(_loc2_ || _loc2_)
                           {
                              §§goto(addr76);
                           }
                           §§goto(addr89);
                        }
                     }
                  }
                  §§goto(addr76);
               }
               §§goto(addr80);
            }
            §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.layerTitleLengthSet);
            if(_loc2_)
            {
               §§goto(addr45);
            }
            §§goto(addr89);
         }
      }
      
      private function layerIconSizeSet(param1:BriskImageDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§push(this.layerIcon);
            if(_loc2_)
            {
               if(§§pop().width > 0)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr106);
               }
               §§goto(addr55);
            }
            addr31:
            §§pop().removeEventListener(BriskImageDynaLibEvent.SIZE_CHANGED,this.layerIconSizeSet);
            if(!(_loc3_ && _loc2_))
            {
               this._iconSizeSet = true;
               if(_loc2_)
               {
                  addr55:
                  §§push(this._titleLengthSet);
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(!(_loc3_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(_loc2_ || Boolean(param1))
                           {
                              §§pop();
                              if(_loc2_)
                              {
                                 §§push(this._iconSizeSet);
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr104);
                           }
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                        addr104:
                        this.checkForIconReposition();
                        §§goto(addr106);
                     }
                  }
                  §§goto(addr106);
               }
               addr106:
               return;
            }
            §§goto(addr104);
         }
         §§goto(addr31);
         §§push(this.layerIcon);
      }
      
      private function checkForIconReposition() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = NaN;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this.layerTitle);
            if(_loc2_)
            {
               if(§§pop().x <= this.layerIcon.x + this.layerIcon.width)
               {
                  if(!_loc3_)
                  {
                     §§push(this.layerIcon);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop().addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleIconRepositioned);
                        if(_loc2_ || _loc3_)
                        {
                        }
                        addr86:
                        §§push(this.layerIcon);
                        if(_loc2_)
                        {
                           §§pop().left = Math.min(this.layerIcon.left + _loc1_,this.layerIcon.x);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              addr115:
                           }
                        }
                     }
                  }
                  §§goto(addr120);
               }
               else
               {
                  §§push(this.layerIcon);
               }
               §§pop().visible = true;
               addr120:
               return;
            }
            addr67:
            §§push(§§pop().x - Math.round(this.layerIcon.width >> 1));
            if(_loc2_)
            {
               §§push(§§pop() - 10);
               if(_loc2_)
               {
                  §§push(§§pop());
               }
            }
            _loc1_ = §§pop();
            if(!_loc3_)
            {
               §§goto(addr86);
            }
            §§goto(addr115);
         }
         §§goto(addr67);
         §§push(this.layerTitle);
      }
      
      private function handleIconRepositioned(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(this.layerIcon);
            if(!_loc3_)
            {
               §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleIconRepositioned);
               if(_loc2_ || Boolean(param1))
               {
               }
               §§goto(addr47);
            }
            §§goto(addr45);
         }
         addr45:
         §§pop().visible = true;
         addr47:
         this.layerIcon;
      }
      
      private function handleRemoved() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.layerIcon);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.layerIcon);
                     if(_loc2_)
                     {
                        §§push(BriskImageDynaLibEvent.SIZE_CHANGED);
                        if(_loc2_ || _loc1_)
                        {
                           §§pop().removeEventListener(§§pop(),this.layerIconSizeSet);
                           if(_loc1_)
                           {
                           }
                        }
                        §§pop().removeEventListener(§§pop(),this.handleIconRepositioned);
                        addr62:
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr88:
                        this.layerTitle.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.layerTitleLengthSet);
                        addr86:
                     }
                  }
                  §§goto(addr93);
               }
               §§push(this.layerTitle);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§goto(addr86);
                     }
                  }
                  addr93:
                  return;
               }
               §§goto(addr88);
            }
            addr60:
            §§goto(addr62);
            §§push(FlexEvent.UPDATE_COMPLETE);
         }
         §§goto(addr60);
         §§push(this.layerIcon);
      }
      
      override public function get measuredHeight() : Number
      {
         return this.headerGroup.measuredHeight;
      }
      
      override public function get measuredWidth() : Number
      {
         return this.headerGroup.measuredWidth;
      }
      
      private function _InfoLayerHeaderComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.width = 227;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc2_ || Boolean(this))
               {
               }
               _loc1_.mxmlContent = [this._InfoLayerHeaderComponent_Group2_i()];
               §§goto(addr51);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.gap = 3;
            if(!_loc3_)
            {
               addr51:
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr83);
               }
               _loc1_.document = this;
               §§goto(addr83);
            }
            addr83:
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _InfoLayerHeaderComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._InfoLayerHeaderComponent_VGroup2_c()];
               if(!_loc2_)
               {
                  _loc1_.id = "headerGroup";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr92);
               }
               §§goto(addr86);
            }
         }
         this.headerGroup = _loc1_;
         if(!_loc2_)
         {
            addr86:
            BindingManager.executeBindings(this,"headerGroup",this.headerGroup);
            §§goto(addr92);
         }
         addr92:
         return _loc1_;
      }
      
      private function _InfoLayerHeaderComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 10;
               if(_loc2_)
               {
               }
               addr46:
               _loc1_.bottom = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.mxmlContent = [this._InfoLayerHeaderComponent_LocaLabel1_i(),this._InfoLayerHeaderComponent_Group3_c()];
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr95);
            }
            _loc1_.document = this;
            addr95:
            return _loc1_;
         }
         _loc1_.right = 10;
         if(_loc3_)
         {
         }
         §§goto(addr46);
      }
      
      private function _InfoLayerHeaderComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.maxWidth = 180;
            if(_loc3_ || _loc2_)
            {
               _loc1_.styleName = "infoLayerStatus";
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr99);
            }
            §§goto(addr89);
         }
         _loc1_.maxDisplayedLines = 2;
         if(_loc3_)
         {
            _loc1_.id = "statusLabel";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr89:
               this.statusLabel = _loc1_;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr99);
            }
         }
         addr99:
         BindingManager.executeBindings(this,"statusLabel",this.statusLabel);
         return _loc1_;
      }
      
      private function _InfoLayerHeaderComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._InfoLayerHeaderComponent_BlueBarComponent1_i(),this._InfoLayerHeaderComponent_VGroup3_c()];
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _InfoLayerHeaderComponent_BlueBarComponent1_i() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                     _loc1_.left = 0;
                     if(_loc2_)
                     {
                        _loc1_.right = 0;
                        if(_loc2_)
                        {
                        }
                        addr78:
                        _loc1_.document = this;
                        if(!(_loc3_ && _loc2_))
                        {
                           addr88:
                           this.blueBar = _loc1_;
                           if(!_loc3_)
                           {
                              addr93:
                              BindingManager.executeBindings(this,"blueBar",this.blueBar);
                           }
                        }
                     }
                     §§goto(addr99);
                  }
               }
               _loc1_.bottom = 0;
               if(_loc2_)
               {
               }
               §§goto(addr99);
            }
            addr61:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr78);
               }
               §§goto(addr93);
            }
            §§goto(addr88);
         }
         _loc1_.id = "blueBar";
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         addr99:
         return _loc1_;
      }
      
      private function _InfoLayerHeaderComponent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.minHeight = 25;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr131);
               }
               _loc1_.top = 5;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.left = 5;
                  if(!_loc2_)
                  {
                     _loc1_.right = 5;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.bottom = 5;
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                        _loc1_.mxmlContent = [this._InfoLayerHeaderComponent_LocaLabel2_i()];
                        §§goto(addr102);
                     }
                     addr97:
                     _loc1_.verticalAlign = "middle";
                     if(!_loc2_)
                     {
                        addr102:
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr131);
                  }
               }
               §§goto(addr121);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc2_)
         {
            §§goto(addr97);
         }
         addr121:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr131);
            }
         }
         addr131:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _InfoLayerHeaderComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc2_)
            {
               _loc1_.maxWidth = 150;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.styleName = "infoLayerTitle";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            _loc1_.id = "layerTitle";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
         }
         addr78:
         this.layerTitle = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            addr88:
            BindingManager.executeBindings(this,"layerTitle",this.layerTitle);
         }
         addr94:
         return _loc1_;
      }
      
      private function _InfoLayerHeaderComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.left = -5;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.bottom = -5;
               if(!_loc3_)
               {
                  _loc1_.id = "layerIcon";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr78);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr78);
         }
         addr78:
         this.layerIcon = _loc1_;
         if(!_loc3_)
         {
            addr83:
            BindingManager.executeBindings(this,"layerIcon",this.layerIcon);
         }
         return _loc1_;
      }
      
      public function ___InfoLayerHeaderComponent_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleRemoved();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get blueBar() : BlueBarComponent
      {
         return this._15876775blueBar;
      }
      
      public function set blueBar(param1:BlueBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._15876775blueBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blueBar",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._15876775blueBar = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerGroup() : Group
      {
         return this._1161933810headerGroup;
      }
      
      public function set headerGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1161933810headerGroup;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerGroup",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1161933810headerGroup = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get layerIcon() : BriskImageDynaLib
      {
         return this._1664780950layerIcon;
      }
      
      public function set layerIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1664780950layerIcon;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1664780950layerIcon = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerIcon",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get layerTitle() : LocaLabel
      {
         return this._58259577layerTitle;
      }
      
      public function set layerTitle(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._58259577layerTitle;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._58259577layerTitle = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerTitle",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get statusLabel() : LocaLabel
      {
         return this._909318622statusLabel;
      }
      
      public function set statusLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._909318622statusLabel;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._909318622statusLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statusLabel",_loc2_,param1));
         addr72:
      }
   }
}

