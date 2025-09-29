package net.bigpoint.cityrama.view.departmentBook.ui.components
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
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.infrastructure.vo.SecurityStatusVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class SecurityGradeComponent extends HGroup implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1835614690rangeImage:BriskImageDynaLib;
      
      private var _1833200713rangeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:SecurityStatusVo;
      
      private var _dataIsDirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function SecurityGradeComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               addr56:
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
               }
               this.mx_internal::_watchers = [];
               if(_loc4_)
               {
                  this.mx_internal::_bindingsByDestination = {};
                  if(_loc4_)
                  {
                     addr66:
                     this.mx_internal::_bindingsBeginWithWord = {};
                     if(_loc4_ || _loc3_)
                     {
                        super();
                        if(!_loc3_)
                        {
                           mx_internal::_document = this;
                           if(_loc4_)
                           {
                           }
                           addr134:
                           §§push(§§newactivation());
                           if(_loc3_ && _loc2_)
                           {
                           }
                           addr169:
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_ || _loc2_)
                           {
                              addr186:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return SecurityGradeComponent[param1];
                              },bindings,watchers);
                              if(!_loc3_)
                              {
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(!_loc3_)
                                 {
                                    mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                    if(!_loc3_)
                                    {
                                       this.horizontalAlign = "center";
                                       if(_loc4_)
                                       {
                                          this.width = 90;
                                          if(_loc4_)
                                          {
                                          }
                                          addr271:
                                          i = 0;
                                          addr270:
                                       }
                                    }
                                 }
                              }
                              addr241:
                              this.gap = 3;
                              if(_loc3_)
                              {
                              }
                              §§goto(addr270);
                           }
                           this.verticalAlign = "middle";
                           if(_loc4_ || _loc1_)
                           {
                              addr256:
                              this.mxmlContent = [this._SecurityGradeComponent_BriskImageDynaLib1_i(),this._SecurityGradeComponent_LocaLabel1_i()];
                              if(_loc4_ || _loc1_)
                              {
                              }
                           }
                           §§goto(addr270);
                        }
                        addr124:
                        if(_watcherSetupUtil == null)
                        {
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr134);
                           }
                           §§goto(addr241);
                        }
                        §§goto(addr186);
                     }
                     addr103:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              addr114:
                              §§pop().§§slot[3] = this;
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§goto(addr124);
                              }
                              §§goto(addr270);
                           }
                        }
                     }
                  }
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§pop().§§slot[1] = this._SecurityGradeComponent_bindingsSetup();
                     if(_loc4_ || _loc2_)
                     {
                        §§goto(addr103);
                     }
                     addr161:
                     §§push(§§newactivation());
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr169);
                     }
                     §§goto(addr271);
                  }
                  §§goto(addr114);
               }
               loop0:
               while(true)
               {
                  §§push(§§newactivation());
                  loop1:
                  while(true)
                  {
                     §§push(§§pop().§§slot[4]);
                     loop2:
                     while(true)
                     {
                        §§push(§§newactivation());
                        while(§§pop() < §§pop().§§slot[1].length)
                        {
                           Binding(bindings[i]).execute();
                           if(_loc3_)
                           {
                              break;
                           }
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§push(§§pop().§§slot[4]);
                              if(_loc4_)
                              {
                                 §§push(uint(§§pop() + 1));
                                 if(!_loc4_)
                                 {
                                    continue loop2;
                                 }
                              }
                              §§push(§§newactivation());
                              if(_loc4_ || _loc3_)
                              {
                                 §§pop().§§slot[4] = §§pop();
                                 if(_loc3_)
                                 {
                                    break;
                                 }
                                 continue loop0;
                              }
                              continue;
                           }
                           continue loop1;
                        }
                        return;
                     }
                  }
               }
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr66);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_departmentBook_ui_components_SecurityGradeComponentWatcherSetupUtil");
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr161);
         }
         §§goto(addr256);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            SecurityGradeComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr49);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:SecurityStatusVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._data = param1;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._dataIsDirty = true;
                     if(_loc3_)
                     {
                        invalidateProperties();
                     }
                  }
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.commitProperties();
            if(!_loc3_)
            {
               if(this._dataIsDirty)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this._dataIsDirty = false;
                  }
               }
               §§goto(addr196);
            }
         }
         §§push(this._data.level);
         if(!(_loc3_ && _loc1_))
         {
            var _loc1_:* = §§pop();
            if(_loc2_ || _loc3_)
            {
               §§push(SecurityStatusVo.LEVEL_1);
               if(!_loc3_)
               {
                  §§push(_loc1_);
                  if(!_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(0);
                           if(_loc2_)
                           {
                           }
                        }
                        else
                        {
                           addr148:
                           §§push(1);
                           if(_loc3_)
                           {
                           }
                        }
                        addr178:
                     }
                     else
                     {
                        §§push(SecurityStatusVo.LEVEL_2);
                        if(!_loc3_)
                        {
                           §§push(_loc1_);
                           if(!(_loc3_ && _loc1_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc2_)
                                 {
                                    §§goto(addr148);
                                 }
                              }
                              else
                              {
                                 §§push(SecurityStatusVo.LEVEL_3);
                                 if(_loc2_)
                                 {
                                    §§push(_loc1_);
                                 }
                              }
                              §§goto(addr178);
                           }
                        }
                     }
                     §§goto(addr178);
                  }
                  if(§§pop() !== §§pop())
                  {
                     §§push(3);
                  }
               }
               §§goto(addr178);
            }
            §§push(2);
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr178);
         }
         switch(§§pop())
         {
            case 0:
               §§push(this.rangeImage);
               if(_loc2_ || _loc1_)
               {
                  §§pop().dynaBmpSourceName = getStyle("imageRangeThree");
                  if(_loc3_ && _loc2_)
                  {
                  }
                  break;
               }
               addr75:
               §§pop().dynaBmpSourceName = getStyle("imageRangeOne");
               if(_loc2_ || _loc3_)
               {
               }
               addr182:
               §§push(this.rangeLabel);
               §§push(this._data.x + " x ");
               if(_loc2_)
               {
                  §§push(§§pop() + this._data.y);
               }
               §§pop().text = §§pop();
               break;
            case 1:
               §§push(this.rangeImage);
               if(_loc2_ || _loc2_)
               {
                  §§pop().dynaBmpSourceName = getStyle("imageRangeTwo");
                  if(_loc2_)
                  {
                  }
                  break;
               }
               §§goto(addr75);
               §§goto(addr182);
            case 2:
               §§goto(addr75);
               §§push(this.rangeImage);
            default:
               §§goto(addr182);
         }
         addr196:
      }
      
      private function _SecurityGradeComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.id = "rangeImage";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr59:
               this.rangeImage = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr75);
            }
            BindingManager.executeBindings(this,"rangeImage",this.rangeImage);
            addr75:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         §§goto(addr59);
      }
      
      private function _SecurityGradeComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "rangeLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr78:
                     BindingManager.executeBindings(this,"rangeLabel",this.rangeLabel);
                     §§goto(addr84);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr84:
               return _loc1_;
            }
         }
         this.rangeLabel = _loc1_;
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr78);
      }
      
      private function _SecurityGradeComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(0);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("imageRangeLib");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"rangeImage.dynaLibName");
                        if(!_loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr90:
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return getStyle("rangeLabelStyleName");
                     },null,"rangeLabel.styleName");
                  }
                  §§goto(addr99);
               }
               addr98:
               addr99:
               return §§pop();
               §§push(§§pop().§§slot[1]);
            }
            §§goto(addr98);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§goto(addr90);
            §§push(1);
         }
         §§goto(addr99);
      }
      
      [Bindable(event="propertyChange")]
      public function get rangeImage() : BriskImageDynaLib
      {
         return this._1835614690rangeImage;
      }
      
      public function set rangeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1835614690rangeImage;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rangeImage",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1835614690rangeImage = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get rangeLabel() : LocaLabel
      {
         return this._1833200713rangeLabel;
      }
      
      public function set rangeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1833200713rangeLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         this._1833200713rangeLabel = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rangeLabel",_loc2_,param1));
         addr50:
      }
   }
}

