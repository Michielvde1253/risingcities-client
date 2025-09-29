package net.bigpoint.cityrama.view.application.ui.skins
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
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.SolidColor;
   import mx.states.AddItems;
   import mx.states.State;
   import mx.styles.*;
   import spark.components.Group;
   import spark.components.SkinnableContainer;
   import spark.components.supportClasses.Skin;
   import spark.primitives.BitmapImage;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class RoundedBorderContainerSkin extends Skin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _RoundedBorderContainerSkin_BitmapImage1:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage2:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage3:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage4:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage5:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage6:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage7:BitmapImage;
      
      public var _RoundedBorderContainerSkin_BitmapImage8:BitmapImage;
      
      public var _RoundedBorderContainerSkin_SolidColor1:SolidColor;
      
      private var _809612678contentGroup:Group;
      
      private var _406820268overlayRect:Rect;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:SkinnableContainer;
      
      public function RoundedBorderContainerSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var _RoundedBorderContainerSkin_Rect1_factory:DeferredInstanceFromFunction;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(!_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr56:
                     §§pop().§§slot[6] = §§pop();
                     if(_loc3_ || _loc3_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc3_ || _loc1_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc3_ || Boolean(this))
                                 {
                                    super();
                                    if(!_loc4_)
                                    {
                                       mx_internal::_document = this;
                                       if(_loc4_)
                                       {
                                       }
                                       addr299:
                                       states = [new State({
                                          "name":"disabled",
                                          "overrides":[new AddItems().initializeFromObject({
                                             "itemsFactory":_RoundedBorderContainerSkin_Rect1_factory,
                                             "destination":null,
                                             "propertyName":"mxmlContent",
                                             "position":"after",
                                             "relativeTo":["_RoundedBorderContainerSkin_BitmapImage8"]
                                          })]
                                       }),new State({
                                          "name":"normal",
                                          "overrides":[]
                                       })];
                                       if(!_loc4_)
                                       {
                                          addr335:
                                          i = 0;
                                       }
                                    }
                                 }
                                 addr273:
                                 this.currentState = "disabled";
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    addr283:
                                    §§push(§§newactivation());
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       addr291:
                                       §§pop().§§slot[4] = new DeferredInstanceFromFunction(this._RoundedBorderContainerSkin_Rect1_i);
                                       if(_loc3_)
                                       {
                                          §§goto(addr299);
                                       }
                                    }
                                 }
                                 §§goto(addr335);
                              }
                           }
                           addr127:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           §§goto(addr291);
                        }
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                        addr181:
                        §§pop().§§slot[6]["init"](null);
                        if(_loc3_)
                        {
                           addr200:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return RoundedBorderContainerSkin[param1];
                           },bindings,watchers);
                           if(_loc3_)
                           {
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc3_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr283);
                              }
                              addr250:
                              this.mxmlContent = [this._RoundedBorderContainerSkin_Group1_i(),this._RoundedBorderContainerSkin_BitmapImage1_i(),this._RoundedBorderContainerSkin_BitmapImage2_i(),this._RoundedBorderContainerSkin_BitmapImage3_i(),this._RoundedBorderContainerSkin_BitmapImage4_i(),this._RoundedBorderContainerSkin_BitmapImage5_i(),this._RoundedBorderContainerSkin_BitmapImage6_i(),this._RoundedBorderContainerSkin_BitmapImage7_i(),this._RoundedBorderContainerSkin_BitmapImage8_i()];
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr299);
                        }
                        §§goto(addr273);
                     }
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§pop().§§slot[6] = getDefinitionByName("_net_bigpoint_cityrama_view_application_ui_skins_RoundedBorderContainerSkinWatcherSetupUtil");
                              if(_loc3_)
                              {
                                 addr173:
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§goto(addr181);
                                 }
                                 §§goto(addr291);
                              }
                              §§goto(addr250);
                           }
                        }
                        §§goto(addr335);
                     }
                     §§goto(addr200);
                  }
                  addr116:
                  §§pop().§§slot[1] = this._RoundedBorderContainerSkin_bindingsSetup();
                  if(!(_loc4_ && _loc1_))
                  {
                     §§goto(addr127);
                  }
                  §§goto(addr299);
               }
               addr338:
               loop0:
               while(true)
               {
                  §§push(§§newactivation());
                  loop1:
                  while(true)
                  {
                     §§push(§§pop().§§slot[5]);
                     while(true)
                     {
                        §§push(§§newactivation());
                        while(true)
                        {
                           if(§§pop() < §§pop().§§slot[1].length)
                           {
                              Binding(bindings[i]).execute();
                              if(!_loc3_)
                              {
                                 continue loop0;
                              }
                              §§push(§§newactivation());
                              if(!(_loc3_ || _loc1_))
                              {
                                 continue loop1;
                              }
                              §§push(§§pop().§§slot[5]);
                              if(!_loc3_)
                              {
                                 break;
                              }
                              §§push(uint(§§pop() + 1));
                              if(_loc4_ && _loc3_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(_loc4_ && _loc3_)
                              {
                                 continue;
                              }
                              §§pop().§§slot[5] = §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 continue loop0;
                              }
                           }
                           return;
                        }
                     }
                  }
               }
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc4_ && _loc1_))
               {
                  §§goto(addr56);
                  §§push(null);
               }
               §§goto(addr116);
            }
            §§goto(addr173);
         }
         §§pop().§§slot[2] = [];
         if(_loc3_ || _loc3_)
         {
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§pop().§§slot[3] = this;
               if(!(_loc4_ && _loc1_))
               {
                  §§goto(addr56);
               }
               §§goto(addr338);
            }
            §§goto(addr181);
         }
         §§goto(addr200);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            RoundedBorderContainerSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            super.updateDisplayList(param1,param2);
         }
      }
      
      private function _RoundedBorderContainerSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.id = "contentGroup";
                  if(_loc3_)
                  {
                  }
               }
            }
            addr83:
            this.contentGroup = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr94:
               return _loc1_;
            }
         }
         §§goto(addr83);
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage1_i() : BitmapImage
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapImage = new BitmapImage();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.rotation = 180;
                  if(_loc2_)
                  {
                  }
                  addr90:
                  this._RoundedBorderContainerSkin_BitmapImage1 = _loc1_;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr100:
                     BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage1",this._RoundedBorderContainerSkin_BitmapImage1);
                  }
               }
            }
            _loc1_.width = 8;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 8;
               if(!_loc2_)
               {
                  _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage1");
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr90);
                  }
               }
               §§goto(addr100);
            }
         }
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage2_i() : BitmapImage
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BitmapImage = new BitmapImage();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.right = 0;
               if(_loc3_)
               {
               }
               §§goto(addr95);
            }
            _loc1_.rotation = -90;
            if(_loc2_ || _loc3_)
            {
               _loc1_.width = 8;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 8;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr84:
                  this._RoundedBorderContainerSkin_BitmapImage2 = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage2");
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr84);
               }
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage2",this._RoundedBorderContainerSkin_BitmapImage2);
         addr95:
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage3_i() : BitmapImage
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapImage = new BitmapImage();
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottom = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.right = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.width = 8;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr95:
               BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage3",this._RoundedBorderContainerSkin_BitmapImage3);
            }
            §§goto(addr101);
         }
         _loc1_.height = 8;
         if(_loc3_ || _loc3_)
         {
            _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage3");
            if(_loc3_)
            {
            }
            §§goto(addr95);
         }
         this._RoundedBorderContainerSkin_BitmapImage3 = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr95);
         }
         addr101:
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage4_i() : BitmapImage
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BitmapImage = new BitmapImage();
         if(_loc2_ || _loc3_)
         {
            _loc1_.bottom = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 0;
               if(!_loc3_)
               {
                  _loc1_.width = 8;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr89:
                  this._RoundedBorderContainerSkin_BitmapImage4 = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr99:
                     BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage4",this._RoundedBorderContainerSkin_BitmapImage4);
                  }
               }
               addr71:
               _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage4");
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr89);
               }
               §§goto(addr99);
            }
            §§goto(addr105);
         }
         _loc1_.height = 8;
         if(_loc2_ || _loc2_)
         {
            _loc1_.rotation = 90;
            if(_loc2_)
            {
               §§goto(addr71);
            }
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage5_i() : BitmapImage
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapImage = new BitmapImage();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.left = 8;
               if(!_loc2_)
               {
                  _loc1_.right = 8;
                  if(_loc3_)
                  {
                     _loc1_.rotation = 180;
                     if(_loc2_)
                     {
                     }
                     addr75:
                     this._RoundedBorderContainerSkin_BitmapImage5 = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage5",this._RoundedBorderContainerSkin_BitmapImage5);
               }
            }
            _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage5");
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr75);
            }
         }
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage6_i() : BitmapImage
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapImage = new BitmapImage();
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.left = 8;
               if(!_loc2_)
               {
                  _loc1_.right = 8;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr62:
                  _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage6");
                  if(_loc3_ || _loc2_)
                  {
                     this._RoundedBorderContainerSkin_BitmapImage6 = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr96);
                  }
               }
            }
            §§goto(addr90);
         }
         _loc1_.rotation = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr62);
         }
         addr90:
         BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage6",this._RoundedBorderContainerSkin_BitmapImage6);
         addr96:
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage7_i() : BitmapImage
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapImage = new BitmapImage();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.top = 8;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.bottom = 8;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.rotation = 90;
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage7");
            if(_loc3_ || _loc2_)
            {
               §§goto(addr80);
            }
            addr80:
            this._RoundedBorderContainerSkin_BitmapImage7 = _loc1_;
            if(!_loc2_)
            {
               addr85:
               BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage7",this._RoundedBorderContainerSkin_BitmapImage7);
            }
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      private function _RoundedBorderContainerSkin_BitmapImage8_i() : BitmapImage
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapImage = new BitmapImage();
         if(!_loc2_)
         {
            _loc1_.right = 0;
            if(!_loc2_)
            {
               _loc1_.top = 8;
               if(_loc3_)
               {
                  _loc1_.bottom = 8;
                  if(!_loc2_)
                  {
                     _loc1_.rotation = -90;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  _loc1_.initialized(this,"_RoundedBorderContainerSkin_BitmapImage8");
                  if(!_loc2_)
                  {
                     this._RoundedBorderContainerSkin_BitmapImage8 = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_BitmapImage8",this._RoundedBorderContainerSkin_BitmapImage8);
         }
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_Rect1_i() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.right = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.bottom = 0;
                     if(!_loc3_)
                     {
                        _loc1_.fill = this._RoundedBorderContainerSkin_SolidColor1_i();
                        if(_loc2_)
                        {
                        }
                     }
                     addr80:
                     BindingManager.executeBindings(this,"overlayRect",this.overlayRect);
                  }
               }
               §§goto(addr86);
            }
            §§goto(addr75);
         }
         _loc1_.initialized(this,"overlayRect");
         if(!(_loc3_ && _loc3_))
         {
            addr75:
            this.overlayRect = _loc1_;
            if(_loc2_)
            {
               §§goto(addr80);
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      private function _RoundedBorderContainerSkin_SolidColor1_i() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(_loc3_)
         {
            this._RoundedBorderContainerSkin_SolidColor1 = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         BindingManager.executeBindings(this,"_RoundedBorderContainerSkin_SolidColor1",this._RoundedBorderContainerSkin_SolidColor1);
         addr38:
         return _loc1_;
      }
      
      private function _RoundedBorderContainerSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc3_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc2_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Object
                        {
                           return new border_corner();
                        },null,"_RoundedBorderContainerSkin_BitmapImage1.source");
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr123:
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(3);
                              if(_loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return new border_corner();
                                 },null,"_RoundedBorderContainerSkin_BitmapImage4.source");
                                 if(_loc3_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc2_ && _loc2_)
                                       {
                                       }
                                       §§goto(addr323);
                                    }
                                    §§goto(addr209);
                                 }
                                 addr206:
                                 §§push(§§newactivation());
                                 if(!_loc2_)
                                 {
                                    addr209:
                                    §§push(§§pop().§§slot[1]);
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(6);
                                       if(!_loc2_)
                                       {
                                          §§pop()[§§pop()] = new Binding(this,function():Object
                                          {
                                             return new border_tile();
                                          },null,"_RoundedBorderContainerSkin_BitmapImage7.source");
                                          if(!_loc2_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc2_ && _loc1_)
                                             {
                                             }
                                             addr305:
                                             §§push(§§pop().§§slot[1]);
                                             if(_loc3_ || Boolean(this))
                                             {
                                                addr314:
                                                §§pop()[9] = new Binding(this,function():Number
                                                {
                                                   return getStyle("disabledOverlayAlpha");
                                                },null,"_RoundedBorderContainerSkin_SolidColor1.alpha");
                                             }
                                          }
                                          addr322:
                                          §§push(result);
                                       }
                                    }
                                    §§goto(addr323);
                                 }
                                 §§goto(addr322);
                              }
                              addr248:
                              §§pop()[§§pop()] = new Binding(this,function():Object
                              {
                                 return new border_tile();
                              },null,"_RoundedBorderContainerSkin_BitmapImage8.source");
                              if(_loc3_)
                              {
                                 addr257:
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§push(§§pop().§§slot[1]);
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§push(8);
                                       if(_loc3_)
                                       {
                                          §§pop()[§§pop()] = new Binding(this,function():uint
                                          {
                                             return getStyle("backgroundDisabledColor");
                                          },null,"_RoundedBorderContainerSkin_SolidColor1.color");
                                          if(_loc2_ && _loc2_)
                                          {
                                          }
                                          §§goto(addr322);
                                       }
                                    }
                                    §§goto(addr314);
                                 }
                                 §§goto(addr322);
                              }
                              §§push(§§newactivation());
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§goto(addr305);
                              }
                              §§goto(addr322);
                           }
                           §§push(4);
                           if(_loc2_ && _loc2_)
                           {
                           }
                           §§goto(addr248);
                        }
                        addr120:
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§goto(addr123);
                        }
                        §§goto(addr305);
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return new border_tile();
                     },null,"_RoundedBorderContainerSkin_BitmapImage5.source");
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_)
                           {
                              addr194:
                              §§push(5);
                              if(_loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return new border_tile();
                                 },null,"_RoundedBorderContainerSkin_BitmapImage6.source");
                                 if(!_loc2_)
                                 {
                                    §§goto(addr206);
                                 }
                              }
                              §§goto(addr248);
                           }
                           §§goto(addr323);
                        }
                        §§goto(addr305);
                     }
                     §§goto(addr322);
                  }
                  addr75:
                  §§push(1);
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return new border_corner();
                     },null,"_RoundedBorderContainerSkin_BitmapImage2.source");
                     if(_loc2_)
                     {
                     }
                     §§goto(addr322);
                  }
                  §§goto(addr248);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || Boolean(this))
               {
                  §§push(7);
                  if(_loc3_)
                  {
                     §§goto(addr248);
                  }
               }
               §§goto(addr314);
            }
            §§push(§§newactivation());
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop().§§slot[1]);
               if(!_loc2_)
               {
                  §§push(2);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return new border_corner();
                     },null,"_RoundedBorderContainerSkin_BitmapImage3.source");
                     if(_loc3_)
                     {
                        §§goto(addr120);
                     }
                     §§goto(addr257);
                  }
                  §§goto(addr314);
               }
               addr323:
               return §§pop();
            }
            §§goto(addr123);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§goto(addr75);
         }
         §§goto(addr194);
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809612678contentGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._809612678contentGroup = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get overlayRect() : Rect
      {
         return this._406820268overlayRect;
      }
      
      public function set overlayRect(param1:Rect) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._406820268overlayRect;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._406820268overlayRect = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"overlayRect",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : SkinnableContainer
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:SkinnableContainer) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._213507019hostComponent = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
   }
}

