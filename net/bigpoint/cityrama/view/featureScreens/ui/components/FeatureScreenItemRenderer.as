package net.bigpoint.cityrama.view.featureScreens.ui.components
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.featureScreens.vo.FeatureScreenStepDataVo;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import spark.components.Group;
   import spark.components.supportClasses.ItemRenderer;
   
   public class FeatureScreenItemRenderer extends ItemRenderer
   {
      private var _951530617content:Group;
      
      private var _1926591367stepHeader:LocaLabel;
      
      private var _702194298stepHeaderGroup:Group;
      
      private var _1324487151stepImage:BriskMCDynaLib;
      
      private var _1428519449stepText:LocaLabel;
      
      private var _2013131750stepTextGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _stepData:FeatureScreenStepDataVo;
      
      private var _titleContainer:DisplayObject;
      
      private var _textContainer:DisplayObject;
      
      private var _titleString:String;
      
      private var _textString:String;
      
      private var _isDirty:Boolean;
      
      private var _textSet:Boolean;
      
      public function FeatureScreenItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc1_)
               {
               }
            }
            §§goto(addr68);
         }
         this.autoDrawBackground = false;
         if(!_loc1_)
         {
            this.width = 230;
            if(!(_loc1_ && Boolean(this)))
            {
               this.mxmlContent = [this._FeatureScreenItemRenderer_Group1_i()];
            }
         }
         addr68:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr65);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || Boolean(param1))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr65:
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
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(param1 is FeatureScreenStepDataVo)
            {
               if(_loc3_)
               {
               }
               addr54:
               this._stepData = param1 as FeatureScreenStepDataVo;
               if(!(_loc3_ && _loc2_))
               {
                  this._isDirty = true;
                  if(!_loc3_)
                  {
                     addr78:
                     this._textSet = false;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               invalidateProperties();
            }
            §§goto(addr90);
         }
         if(param1 != this._stepData)
         {
            if(!(_loc3_ && _loc2_))
            {
               super.data = param1;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr54);
            }
            §§goto(addr78);
         }
         addr90:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               §§push(this._stepData);
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_ || _loc2_)
                  {
                     addr71:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        addr105:
                        if(!§§pop())
                        {
                           if(!(_loc1_ && _loc2_))
                           {
                              addr113:
                              §§push(this.stepImage);
                              if(!_loc1_)
                              {
                                 §§push(this._stepData);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(§§pop().dynaLibName);
                                    if(!(_loc1_ && Boolean(this)))
                                    {
                                       §§pop().dynaLibName = §§pop();
                                       if(_loc2_)
                                       {
                                       }
                                       addr250:
                                       this.visible = false;
                                       §§goto(addr253);
                                    }
                                    addr182:
                                    §§pop().addEventListener(§§pop(),this.setTextPosition);
                                    if(!_loc1_)
                                    {
                                       addr187:
                                       this._titleString = this._stepData.title;
                                       if(_loc2_ || _loc2_)
                                       {
                                          this._textString = this._stepData.text;
                                          if(_loc1_)
                                          {
                                          }
                                       }
                                       §§goto(addr253);
                                    }
                                    addr206:
                                    §§goto(addr253);
                                 }
                                 addr150:
                                 §§push(§§pop().dynaMCName);
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§pop().dynaMCSourceName = §§pop();
                                    if(_loc2_ || _loc1_)
                                    {
                                       addr168:
                                       if(!this._textSet)
                                       {
                                          if(!(_loc1_ && Boolean(this)))
                                          {
                                             §§goto(addr176);
                                          }
                                       }
                                       §§goto(addr187);
                                    }
                                    §§goto(addr206);
                                 }
                                 §§goto(addr182);
                              }
                              addr216:
                              §§push(null);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§pop().dynaLibName = §§pop();
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§push(this.stepImage);
                                 }
                                 §§goto(addr250);
                              }
                              §§pop().dynaMCSourceName = §§pop();
                              if(_loc2_ || _loc2_)
                              {
                              }
                              §§goto(addr250);
                           }
                           §§push(this.stepImage);
                           if(!_loc1_)
                           {
                              §§goto(addr150);
                              §§push(this._stepData);
                           }
                           else
                           {
                              §§goto(addr216);
                           }
                           §§goto(addr216);
                        }
                        else
                        {
                           §§push(this.stepImage);
                           if(!(_loc1_ && _loc1_))
                           {
                              §§goto(addr216);
                           }
                        }
                        §§goto(addr216);
                        §§push(null);
                     }
                     if(§§pop())
                     {
                        if(!(_loc1_ && _loc1_))
                        {
                           this.content.visible = false;
                           if(_loc2_ || _loc2_)
                           {
                           }
                           addr176:
                           §§push(this.stepImage);
                           if(_loc2_)
                           {
                              §§push(BriskMCDynaLibEvent.LOAD_COMPLETE);
                           }
                           addr253:
                           return;
                        }
                        addr100:
                        §§push(this._stepData);
                     }
                     §§goto(addr250);
                  }
                  §§pop();
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr113);
               }
               §§push(§§pop().isEmpty);
               if(!_loc1_)
               {
                  §§goto(addr105);
               }
               §§goto(addr168);
            }
            this._isDirty = false;
            if(_loc2_ || _loc1_)
            {
               §§goto(addr100);
            }
            §§goto(addr187);
         }
         §§push(this._isDirty);
         if(_loc2_ || _loc1_)
         {
            §§push(§§pop());
            if(_loc2_ || _loc1_)
            {
               §§goto(addr71);
            }
            §§goto(addr105);
         }
         §§goto(addr168);
      }
      
      private function setTextPosition(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this.stepImage);
            if(_loc2_ || Boolean(this))
            {
               §§pop().removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.setTextPosition);
               if(_loc2_ || Boolean(this))
               {
                  this._titleContainer = this.stepImage.movieClip.getChildByName("titleBox");
                  if(!_loc3_)
                  {
                     this._textContainer = this.stepImage.movieClip.getChildByName("textBox");
                     if(!(_loc3_ && _loc2_))
                     {
                        if(this._titleContainer)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        addr81:
                        if(this._textContainer)
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              this._textContainer.visible = false;
                              if(_loc2_ || Boolean(this))
                              {
                                 this._textContainer.alpha = 0;
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                                 addr382:
                                 invalidateProperties();
                                 §§goto(addr384);
                              }
                              addr125:
                              §§push(this._titleString);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                    addr254:
                                    §§push(§§pop());
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             §§pop();
                                             if(_loc2_)
                                             {
                                                §§push(Boolean(this._titleContainer));
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                             addr303:
                                             §§push(this.stepText);
                                             if(_loc2_ || Boolean(this))
                                             {
                                                §§pop().text = this._textString;
                                                if(_loc2_ || Boolean(param1))
                                                {
                                                   addr322:
                                                   §§push(this.stepText);
                                                }
                                             }
                                             §§pop().visible = true;
                                             if(_loc2_ || Boolean(param1))
                                             {
                                                §§goto(addr333);
                                             }
                                             this.content.visible = true;
                                             if(_loc2_ || _loc3_)
                                             {
                                             }
                                             §§goto(addr382);
                                          }
                                          addr257:
                                          §§pop();
                                          if(!_loc3_)
                                          {
                                             addr263:
                                             if(Boolean(this._textContainer))
                                             {
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                             §§goto(addr333);
                                          }
                                          this.stepTextGroup.width = this._textContainer.width;
                                          if(!_loc3_)
                                          {
                                             addr274:
                                             this.stepTextGroup.height = this._textContainer.height;
                                             if(!_loc3_)
                                             {
                                                addr282:
                                                this.stepTextGroup.x = this._textContainer.x;
                                                if(_loc3_)
                                                {
                                                }
                                                §§goto(addr333);
                                             }
                                             this.stepTextGroup.y = this._textContainer.y;
                                             if(_loc2_ || Boolean(param1))
                                             {
                                                §§goto(addr303);
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && Boolean(param1)))
                                          {
                                             this.stepHeaderGroup.width = this._titleContainer.width;
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                this.stepHeaderGroup.height = this._titleContainer.height;
                                                if(_loc2_ || _loc2_)
                                                {
                                                   this.stepHeaderGroup.x = this._titleContainer.x;
                                                   if(_loc3_ && Boolean(this))
                                                   {
                                                   }
                                                   addr333:
                                                   this._textContainer = null;
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   addr384:
                                                   return;
                                                }
                                             }
                                             §§goto(addr282);
                                          }
                                       }
                                       addr248:
                                       §§push(this._textString);
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          §§goto(addr257);
                                       }
                                    }
                                    §§goto(addr263);
                                 }
                                 addr253:
                                 §§goto(addr254);
                                 §§push(§§pop());
                              }
                              §§push(§§pop());
                              if(!_loc3_)
                              {
                                 §§goto(addr253);
                              }
                              §§goto(addr257);
                           }
                           this._titleContainer = null;
                           if(_loc2_ || _loc2_)
                           {
                           }
                           §§goto(addr382);
                        }
                        §§push(this.stepImage);
                        if(_loc2_ || _loc3_)
                        {
                           §§pop().invalidateDisplayList();
                           if(_loc2_)
                           {
                              §§goto(addr125);
                           }
                           addr239:
                           this.stepHeader.visible = true;
                           addr237:
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§goto(addr248);
                           }
                           §§goto(addr263);
                        }
                     }
                     addr353:
                     §§push(this.stepImage);
                  }
                  this._textSet = true;
                  if(!_loc3_)
                  {
                     §§goto(addr353);
                  }
                  §§goto(addr382);
               }
               this._titleContainer.visible = false;
               if(!_loc3_)
               {
                  this._titleContainer.alpha = 0;
                  if(!_loc3_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr303);
               }
               §§goto(addr274);
            }
            §§pop().visible = true;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr303);
            }
            §§goto(addr382);
         }
         this.stepHeaderGroup.y = this._titleContainer.y;
         if(!_loc3_)
         {
            §§push(this.stepHeader);
            if(!_loc3_)
            {
               §§pop().text = this._titleString;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr237);
               }
            }
            §§goto(addr239);
         }
         §§goto(addr322);
      }
      
      private function _FeatureScreenItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._FeatureScreenItemRenderer_BriskMCDynaLib1_i(),this._FeatureScreenItemRenderer_Group2_i(),this._FeatureScreenItemRenderer_Group3_i()];
               if(_loc3_)
               {
                  _loc1_.id = "content";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr80);
            }
         }
         this.content = _loc1_;
         if(_loc3_)
         {
            addr80:
            BindingManager.executeBindings(this,"content",this.content);
            §§goto(addr86);
         }
         addr86:
         return _loc1_;
      }
      
      private function _FeatureScreenItemRenderer_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 230;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr51);
         }
         _loc1_.height = 294;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr51);
         }
         addr51:
         _loc1_.id = "stepImage";
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr93);
            }
         }
         this.stepImage = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"stepImage",this.stepImage);
         return _loc1_;
      }
      
      private function _FeatureScreenItemRenderer_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._FeatureScreenItemRenderer_LocaLabel1_i()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "stepHeaderGroup";
               if(_loc2_)
               {
               }
               §§goto(addr76);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr76);
               }
            }
         }
         this.stepHeaderGroup = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"stepHeaderGroup",this.stepHeaderGroup);
         }
         addr76:
         return _loc1_;
      }
      
      private function _FeatureScreenItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.visible = false;
            if(!_loc3_)
            {
               _loc1_.styleName = "featureBubbleHead";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                     }
                  }
                  addr57:
                  _loc1_.id = "stepHeader";
                  if(_loc2_)
                  {
                  }
                  this.stepHeader = _loc1_;
                  if(_loc2_)
                  {
                     addr84:
                     BindingManager.executeBindings(this,"stepHeader",this.stepHeader);
                  }
               }
               _loc1_.setStyle("verticalAlign","middle");
               if(!_loc3_)
               {
                  §§goto(addr57);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
         }
         §§goto(addr57);
      }
      
      private function _FeatureScreenItemRenderer_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._FeatureScreenItemRenderer_LocaLabel2_i()];
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "stepTextGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr87);
                     }
                  }
               }
               §§goto(addr81);
            }
         }
         this.stepTextGroup = _loc1_;
         if(!_loc2_)
         {
            addr81:
            BindingManager.executeBindings(this,"stepTextGroup",this.stepTextGroup);
            §§goto(addr87);
         }
         addr87:
         return _loc1_;
      }
      
      private function _FeatureScreenItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.styleName = "featureBubbleText";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr111);
               }
               addr78:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr105);
               }
               §§goto(addr100);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
               addr100:
               this.stepText = _loc1_;
               if(!_loc2_)
               {
                  addr105:
                  BindingManager.executeBindings(this,"stepText",this.stepText);
               }
            }
            §§goto(addr111);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.setStyle("verticalAlign","middle");
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "stepText";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr105);
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      [Bindable(event="propertyChange")]
      public function get content() : Group
      {
         return this._951530617content;
      }
      
      public function set content(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._951530617content;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._951530617content = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"content",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepHeader() : LocaLabel
      {
         return this._1926591367stepHeader;
      }
      
      public function set stepHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1926591367stepHeader;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1926591367stepHeader = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepHeader",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepHeaderGroup() : Group
      {
         return this._702194298stepHeaderGroup;
      }
      
      public function set stepHeaderGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._702194298stepHeaderGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._702194298stepHeaderGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepHeaderGroup",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get stepImage() : BriskMCDynaLib
      {
         return this._1324487151stepImage;
      }
      
      public function set stepImage(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1324487151stepImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1324487151stepImage = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepImage",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get stepText() : LocaLabel
      {
         return this._1428519449stepText;
      }
      
      public function set stepText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1428519449stepText;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1428519449stepText = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get stepTextGroup() : Group
      {
         return this._2013131750stepTextGroup;
      }
      
      public function set stepTextGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2013131750stepTextGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2013131750stepTextGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stepTextGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

