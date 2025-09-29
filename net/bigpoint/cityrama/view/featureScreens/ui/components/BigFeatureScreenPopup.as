package net.bigpoint.cityrama.view.featureScreens.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.featureScreens.vo.BigFeatureScreenVO;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class BigFeatureScreenPopup extends PaperPopupWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _951530617content:Group;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1006495386imageContainer:BriskMCDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean;
      
      private var _featureData:BigFeatureScreenVO;
      
      private var _textSet:Boolean;
      
      private var _titles:Vector.<String>;
      
      private var _texts:Vector.<String>;
      
      public function BigFeatureScreenPopup()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
               }
            }
            this.showBackButton = false;
            if(_loc2_ || _loc2_)
            {
               this.width = 785;
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr78);
            }
         }
         this.height = 430;
         if(_loc2_)
         {
            addr78:
            this.styleName = "featureScreen";
            if(!_loc1_)
            {
               addr83:
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._BigFeatureScreenPopup_Array1_c);
            }
            return;
         }
         §§goto(addr83);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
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
      
      public function set data(param1:BigFeatureScreenVO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._featureData))
            {
               if(_loc3_)
               {
               }
               addr45:
               invalidateProperties();
            }
            §§goto(addr47);
         }
         this._isDirty = true;
         if(!(_loc3_ && _loc3_))
         {
            this._featureData = param1;
            if(!_loc3_)
            {
               §§goto(addr45);
            }
         }
         addr47:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.commitProperties();
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(this._featureData);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop());
                  if(!_loc1_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc1_ && _loc1_))
                        {
                           §§pop();
                           if(_loc2_ || _loc1_)
                           {
                              §§push(this._isDirty);
                              if(_loc2_)
                              {
                                 §§push(§§pop());
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                              }
                              addr201:
                              if(!§§pop())
                              {
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                                 addr271:
                                 this.imageContainer.dynaMCSourceName = null;
                                 §§goto(addr268);
                              }
                              addr232:
                              addr230:
                              if(this._featureData.layerStyleName != "")
                              {
                                 if(_loc2_)
                                 {
                                    this.setStyle("styleName",this._featureData.layerStyleName);
                                    if(_loc1_)
                                    {
                                       §§goto(addr279);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr268);
                                 }
                              }
                              §§goto(addr268);
                           }
                           addr97:
                           this.title = this._featureData.popuptitle;
                           if(!_loc1_)
                           {
                              this.flavorText.text = this._featureData.popupflavour;
                              if(_loc1_ && _loc2_)
                              {
                              }
                              addr180:
                              this._titles = this._featureData.titles;
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr192);
                              }
                              §§goto(addr201);
                              §§push(this._textSet);
                           }
                           §§goto(addr201);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        this.content.visible = false;
                        if(!_loc1_)
                        {
                           this._isDirty = false;
                           if(!_loc1_)
                           {
                              §§push(this._featureData);
                              if(_loc2_)
                              {
                              }
                              §§goto(addr232);
                           }
                           §§goto(addr180);
                        }
                        addr192:
                        this._texts = this._featureData.texts;
                        if(_loc1_)
                        {
                        }
                        §§goto(addr268);
                     }
                  }
                  §§goto(addr268);
               }
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§goto(addr97);
                  }
                  addr153:
                  §§push(this.imageContainer);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addr164:
                     §§push(this._featureData.dynaMCName);
                     if(!(_loc1_ && _loc2_))
                     {
                        addr172:
                        §§pop().dynaMCSourceName = §§pop();
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr180);
                        }
                     }
                     §§pop().addEventListener(§§pop(),this.setTextPosition);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§goto(addr230);
                     }
                     §§goto(addr201);
                  }
               }
               else
               {
                  §§push(this.imageContainer);
                  if(_loc2_)
                  {
                     addr250:
                     §§push(null);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§pop().dynaLibName = §§pop();
                        if(_loc2_)
                        {
                           §§goto(addr268);
                        }
                        addr268:
                        §§goto(addr270);
                     }
                     §§goto(addr271);
                  }
               }
               addr270:
               if(_loc2_ || Boolean(this))
               {
                  addr279:
                  this.visible = false;
               }
               return;
            }
            §§push(this.imageContainer);
            if(_loc2_ || _loc1_)
            {
               §§push(this._featureData);
               if(!(_loc1_ && _loc1_))
               {
                  §§push(§§pop().dynaLibName);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§pop().dynaLibName = §§pop();
                     if(_loc2_)
                     {
                        §§goto(addr153);
                     }
                     §§goto(addr192);
                  }
                  §§goto(addr172);
               }
               §§goto(addr164);
            }
            else
            {
               §§goto(addr250);
            }
         }
         §§push(this.imageContainer);
         if(!(_loc1_ && _loc1_))
         {
            §§goto(addr164);
            §§push(BriskMCDynaLibEvent.LOAD_COMPLETE);
         }
         §§goto(addr271);
      }
      
      private function setTextPosition(param1:Event) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:* = false;
         var _loc4_:DisplayObject = null;
         var _loc5_:DisplayObject = null;
         var _loc6_:Group = null;
         var _loc7_:LocaLabel = null;
         if(!(_loc9_ && Boolean(this)))
         {
            this.imageContainer.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.setTextPosition);
         }
         var _loc3_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc2_);
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               §§push(!§§pop());
            }
            while(true)
            {
               if(!§§pop())
               {
                  if(_loc8_ || Boolean(param1))
                  {
                     break;
                  }
                  §§goto(addr439);
               }
               §§push(true);
               if(!(_loc8_ || _loc2_))
               {
                  continue;
               }
               _loc2_ = §§pop();
               if(_loc9_)
               {
                  break;
               }
               _loc4_ = null;
               _loc5_ = null;
               if(!(_loc9_ && _loc2_))
               {
                  if(this._texts.length > _loc3_)
                  {
                     if(_loc8_ || Boolean(param1))
                     {
                        §§push(this.imageContainer);
                        if(_loc8_)
                        {
                           _loc4_ = §§pop().movieClip.getChildByName("textbox" + (_loc3_ + 1).toString());
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              _loc2_ = false;
                           }
                        }
                        addr179:
                        §§pop().invalidateDisplayList();
                        if(!_loc9_)
                        {
                           addr182:
                           if(_loc5_)
                           {
                              if(!_loc9_)
                              {
                                 addr186:
                                 _loc6_ = new Group();
                                 _loc7_ = new LocaLabel();
                                 if(_loc8_)
                                 {
                                    this.content.addElement(_loc6_);
                                    if(_loc8_)
                                    {
                                       _loc7_.styleName = "featureBubbleHead";
                                       if(_loc8_)
                                       {
                                       }
                                       addr237:
                                       _loc6_.addElement(_loc7_);
                                       if(!_loc9_)
                                       {
                                          _loc6_.width = _loc5_.width;
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                          }
                                       }
                                       addr253:
                                       _loc6_.height = _loc5_.height;
                                       if(!_loc9_)
                                       {
                                          addr259:
                                          _loc6_.x = _loc5_.x;
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             _loc6_.y = _loc5_.y + 28;
                                             if(_loc8_)
                                             {
                                             }
                                          }
                                       }
                                       addr291:
                                       _loc7_.visible = true;
                                    }
                                    _loc7_.text = this._titles[_loc3_];
                                    if(!(_loc9_ && Boolean(this)))
                                    {
                                       §§goto(addr291);
                                    }
                                 }
                                 _loc7_.setStyle("verticalAlign","middle");
                                 if(!_loc9_)
                                 {
                                    _loc7_.width = _loc5_.width;
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       _loc7_.height = _loc5_.height;
                                       if(_loc8_)
                                       {
                                          §§goto(addr237);
                                       }
                                    }
                                    §§goto(addr259);
                                 }
                                 §§goto(addr253);
                              }
                           }
                           if(_loc4_)
                           {
                              if(!_loc8_)
                              {
                                 continue loop0;
                              }
                           }
                           addr400:
                           _loc3_++;
                           continue loop0;
                        }
                     }
                     addr298:
                     _loc6_ = new Group();
                     if(_loc8_)
                     {
                        this.content.addElementAt(_loc6_,this.content.numElements);
                     }
                     _loc7_ = new LocaLabel();
                     _loc7_.styleName = "featureBubbleText";
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        _loc7_.setStyle("verticalAlign","middle");
                        if(!_loc9_)
                        {
                           _loc7_.width = _loc4_.width;
                           if(_loc8_ || _loc2_)
                           {
                              _loc7_.height = _loc4_.height;
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 _loc6_.addElement(_loc7_);
                                 if(_loc8_)
                                 {
                                    _loc6_.width = _loc4_.width;
                                    if(_loc8_ || Boolean(param1))
                                    {
                                    }
                                    addr397:
                                    _loc7_.visible = true;
                                 }
                                 _loc6_.height = _loc4_.height;
                                 if(_loc8_)
                                 {
                                    _loc6_.x = _loc4_.x;
                                    if(_loc8_)
                                    {
                                    }
                                 }
                              }
                           }
                           §§goto(addr400);
                        }
                     }
                     _loc6_.y = _loc4_.y + 28;
                     if(_loc8_)
                     {
                        _loc7_.text = this._texts[_loc3_];
                        if(_loc8_)
                        {
                        }
                        §§goto(addr400);
                     }
                     §§goto(addr397);
                  }
                  if(this._titles.length > _loc3_)
                  {
                     if(_loc9_)
                     {
                        continue loop0;
                     }
                     §§push(this.imageContainer);
                     if(_loc8_)
                     {
                        _loc5_ = §§pop().movieClip.getChildByName("titlebox" + (_loc3_ + 1).toString());
                        if(_loc8_)
                        {
                           _loc2_ = false;
                        }
                     }
                     §§goto(addr179);
                  }
                  if(_loc5_)
                  {
                     if(_loc8_ || Boolean(param1))
                     {
                        _loc5_.visible = false;
                        if(_loc8_ || _loc2_)
                        {
                        }
                        §§goto(addr186);
                     }
                     §§goto(addr298);
                  }
                  addr158:
                  if(_loc4_)
                  {
                     if(!_loc9_)
                     {
                        _loc4_.visible = false;
                        if(_loc8_)
                        {
                           _loc4_.alpha = 0;
                           if(_loc8_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr182);
                        }
                     }
                     §§goto(addr298);
                  }
                  §§goto(addr179);
                  §§push(this.imageContainer);
               }
               _loc5_.alpha = 0;
               if(!(_loc9_ && Boolean(param1)))
               {
                  §§goto(addr158);
               }
               §§goto(addr186);
            }
            this.content.visible = true;
            if(_loc8_ || _loc2_)
            {
               this._textSet = true;
            }
            addr439:
            return;
         }
      }
      
      private function _BigFeatureScreenPopup_Array1_c() : Array
      {
         return [this._BigFeatureScreenPopup_Group1_i()];
      }
      
      private function _BigFeatureScreenPopup_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         _loc1_.height = 380;
         if(!_loc2_)
         {
            _loc1_.top = 30;
            if(_loc2_)
            {
            }
            addr73:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr90);
               }
            }
            §§goto(addr100);
         }
         _loc1_.left = -15;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._BigFeatureScreenPopup_Group2_c(),this._BigFeatureScreenPopup_HGroup1_c(),this._BigFeatureScreenPopup_BriskMCDynaLib1_i()];
            if(!_loc2_)
            {
               _loc1_.id = "content";
               if(!_loc2_)
               {
                  §§goto(addr73);
               }
               §§goto(addr100);
            }
         }
         addr90:
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            addr100:
            this.content = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"content",this.content);
            }
         }
         return _loc1_;
      }
      
      private function _BigFeatureScreenPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         _loc1_.height = 30;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr58);
               }
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BigFeatureScreenPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 95;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 32;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr105);
            }
            §§goto(addr76);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = -4;
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc2_))
               {
                  addr76:
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || _loc2_)
                  {
                     addr93:
                     _loc1_.mxmlContent = [this._BigFeatureScreenPopup_LocaLabel1_i()];
                     if(!_loc3_)
                     {
                        addr100:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr105);
               }
               §§goto(addr100);
            }
            §§goto(addr93);
         }
         addr105:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BigFeatureScreenPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            _loc1_.styleName = "flavorText";
            §§goto(addr34);
         }
         _loc1_.maxDisplayedLines = 2;
         if(!_loc3_)
         {
            addr34:
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "flavorText";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.flavorText = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               addr83:
               BindingManager.executeBindings(this,"flavorText",this.flavorText);
            }
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _BigFeatureScreenPopup_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.top = 28;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "imageContainer";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr74:
               BindingManager.executeBindings(this,"imageContainer",this.imageContainer);
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr74);
         }
         this.imageContainer = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr74);
         }
         addr80:
         return _loc1_;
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._951530617content = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"content",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._1684755691flavorText = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr58);
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get imageContainer() : BriskMCDynaLib
      {
         return this._1006495386imageContainer;
      }
      
      public function set imageContainer(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1006495386imageContainer;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._1006495386imageContainer = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"imageContainer",_loc2_,param1));
               }
            }
         }
         addr62:
      }
   }
}

