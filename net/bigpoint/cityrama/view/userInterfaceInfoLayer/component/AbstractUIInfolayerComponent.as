package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component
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
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.skin.AbstractUIInfolayerComponentSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.SkinnableContainer;
   
   public class AbstractUIInfolayerComponent extends SkinnableContainer
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var backgroundGroup:Group;
      
      public var header:HeaderComponent;
      
      public var headerIcon:BriskImageDynaLib;
      
      public var topInformation:LocaLabel;
      
      protected var _data:AbstractUIInfolayerContentVo;
      
      protected var _dirty:Boolean;
      
      private var _skinDirty:Boolean;
      
      public function AbstractUIInfolayerComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var factory:IFlexModuleFactory;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         factory = param1;
         if(!_loc3_)
         {
            super.moduleFactory = factory;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!this.styleDeclaration)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               addr89:
               this.styleDeclaration.defaultFactory = function():void
               {
                  this.skinClass = AbstractUIInfolayerComponentSkin;
               };
            }
            §§goto(addr93);
         }
         this.styleDeclaration = new CSSStyleDeclaration(null,styleManager);
         if(!_loc3_)
         {
            §§goto(addr89);
         }
         addr93:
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
      
      public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_ && _loc2_)
               {
               }
               addr57:
               this._skinDirty = true;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr69);
            }
            invalidateProperties();
            §§goto(addr69);
         }
         this._dirty = true;
         if(!(_loc3_ && _loc2_))
         {
            this._data = param1;
            if(_loc2_)
            {
            }
            addr69:
            return;
         }
         §§goto(addr57);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._dirty)
            {
               if(_loc2_)
               {
                  this._dirty = false;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr78);
               }
               §§push(this.header);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§pop().label = this._data.headerString;
                  if(_loc2_ || _loc3_)
                  {
                     §§push(this.header);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(§§pop().labelDisplay);
                        if(!_loc3_)
                        {
                           §§pop().percentWidth = 80;
                           if(!(_loc3_ && _loc2_))
                           {
                              addr78:
                              §§push(this.header);
                              if(!_loc3_)
                              {
                                 addr83:
                                 §§pop().labelDisplay.styleName = "UIInfolayerheader";
                                 §§goto(addr150);
                              }
                              addr94:
                              §§push(this.header);
                              §§push(this._data.headerString == "");
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(!§§pop());
                              }
                              §§pop().includeInLayout = §§pop().visible = §§pop();
                              if(_loc3_)
                              {
                              }
                              this.headerIcon.briskDynaVo = this._data.headerIconDynaVo;
                              if(_loc2_ || Boolean(this))
                              {
                              }
                              §§goto(addr150);
                           }
                           addr150:
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(this.header);
                           }
                           this.updateSkin();
                           return;
                        }
                        §§goto(addr83);
                     }
                  }
               }
               §§goto(addr94);
            }
            addr144:
            super.commitProperties();
            if(_loc2_)
            {
            }
            §§goto(addr83);
         }
         if(this._data.headerIconDynaVo != null)
         {
            if(_loc2_)
            {
               §§goto(addr78);
            }
         }
         §§goto(addr144);
      }
      
      protected function updateSkin() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._skinDirty);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§pop();
                        if(_loc2_)
                        {
                           §§push(this._data == null);
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr46);
               }
            }
            addr46:
            if(§§pop())
            {
               if(!_loc3_)
               {
                  this._skinDirty = false;
               }
            }
            return;
            §§push(!§§pop());
         }
         var _loc1_:* = this._data.alignment;
         if(!_loc3_)
         {
            §§push(AbstractUIInfolayerContentVo.ALIGN_TOP);
            if(!_loc3_)
            {
               §§push(_loc1_);
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(0);
                        if(!_loc2_)
                        {
                           addr179:
                        }
                     }
                     addr197:
                     switch(§§pop())
                     {
                        case 0:
                           skin.currentState = "indicator_bottom";
                           if(!(_loc3_ && Boolean(this)))
                           {
                              break;
                           }
                           addr83:
                           break;
                        case 1:
                           skin.currentState = "indicator_top";
                           if(_loc2_)
                           {
                              break;
                           }
                           addr102:
                           break;
                        case 2:
                           skin.currentState = "indicator_left";
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr83);
                           }
                           break;
                        case 3:
                           skin.currentState = "indicator_right";
                           if(_loc2_ || Boolean(this))
                           {
                              §§goto(addr102);
                           }
                     }
                     §§goto(addr46);
                  }
                  else
                  {
                     §§push(AbstractUIInfolayerContentVo.ALIGN_BOTTOM);
                     if(_loc2_)
                     {
                     }
                     addr182:
                     if(§§pop() !== _loc1_)
                     {
                        §§push(4);
                     }
                     §§goto(addr197);
                  }
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr197);
               }
               addr161:
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(2);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr179);
                     }
                  }
                  §§goto(addr197);
               }
               else
               {
                  §§goto(addr182);
                  §§push(AbstractUIInfolayerContentVo.ALIGN_LEFT);
               }
               §§goto(addr184);
            }
            §§push(_loc1_);
            if(!(_loc3_ && _loc3_))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr197);
               }
               else
               {
                  §§push(AbstractUIInfolayerContentVo.ALIGN_RIGHT);
                  if(_loc2_)
                  {
                     §§push(_loc1_);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr182);
               }
            }
            §§goto(addr161);
         }
         §§push(1);
         if(_loc2_)
         {
         }
         §§goto(addr197);
      }
      
      override public function move(param1:Number, param2:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = this._data.alignment;
         if(!_loc4_)
         {
            §§push(AbstractUIInfolayerContentVo.ALIGN_TOP);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(_loc3_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                        addr167:
                        §§push(2);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(AbstractUIInfolayerContentVo.ALIGN_BOTTOM);
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        §§push(_loc3_);
                        if(!_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc5_)
                              {
                                 §§push(1);
                                 if(_loc4_ && Boolean(_loc3_))
                                 {
                                    addr190:
                                 }
                              }
                           }
                           else
                           {
                              §§push(AbstractUIInfolayerContentVo.ALIGN_RIGHT);
                              if(_loc4_)
                              {
                              }
                           }
                           addr182:
                           §§push(3);
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§goto(addr190);
                           }
                        }
                     }
                     §§push(_loc3_);
                     if(_loc5_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr167);
                           }
                        }
                        else
                        {
                           §§push(AbstractUIInfolayerContentVo.ALIGN_LEFT);
                        }
                        §§goto(addr182);
                     }
                  }
                  §§goto(addr195);
               }
               §§goto(addr181);
            }
            addr181:
            if(§§pop() === §§pop())
            {
               §§goto(addr182);
            }
            else
            {
               §§push(4);
            }
            addr195:
            switch(§§pop())
            {
               case 0:
                  §§push(param1);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(width / 2);
                     if(_loc5_)
                     {
                        §§push(§§pop() - §§pop());
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§push(§§pop());
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              param1 = §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(param2);
                                 if(_loc5_ || Boolean(param2))
                                 {
                                    §§push(§§pop() - height);
                                    if(_loc5_)
                                    {
                                    }
                                 }
                                 addr68:
                                 param2 = §§pop();
                                 if(!(_loc5_ || Boolean(this)))
                                 {
                                    addr103:
                                    break;
                                 }
                              }
                              break;
                           }
                        }
                        §§push(§§pop());
                        if(_loc5_)
                        {
                           §§goto(addr68);
                        }
                        else
                        {
                           addr81:
                           §§push(width / 2);
                        }
                        §§goto(addr103);
                     }
                     §§push(§§pop() - §§pop());
                     if(_loc5_)
                     {
                     }
                     addr88:
                     param1 = §§pop();
                     if(_loc5_ || Boolean(param1))
                     {
                        §§goto(addr103);
                     }
                     break;
                  }
                  addr87:
                  §§goto(addr88);
                  §§push(§§pop());
               case 1:
                  §§push(param1);
                  if(!_loc4_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr87);
               case 2:
               case 3:
            }
            super.move(param1,param2);
            return;
            §§push(_loc3_);
         }
         §§push(0);
         if(!_loc5_)
         {
            §§goto(addr190);
         }
         §§goto(addr195);
      }
   }
}

