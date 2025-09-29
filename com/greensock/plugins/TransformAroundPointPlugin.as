package com.greensock.plugins
{
   import com.greensock.*;
   import com.greensock.core.*;
   import flash.display.*;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   
   public class TransformAroundPointPlugin extends TweenPlugin
   {
      private static var _classInitted:Boolean;
      
      private static var _isFlex:Boolean;
      
      public static const API:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         API = 1;
      }
      
      protected var _useAddElement:Boolean;
      
      protected var _local:Point;
      
      protected var _proxy:DisplayObject;
      
      protected var _target:DisplayObject;
      
      protected var _point:Point;
      
      protected var _proxySizeData:Object;
      
      protected var _shortRotation:ShortRotationPlugin;
      
      public function TransformAroundPointPlugin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr36);
         }
         this.propName = "transformAroundPoint";
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr36);
         }
         addr36:
         this.overwriteProps = ["x","y"];
         if(_loc1_)
         {
            this.priority = -1;
         }
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         var _loc5_:Point = null;
         var _loc6_:PropTween = null;
         var _loc7_:* = 0;
         var _loc8_:Number = NaN;
         if(!_loc11_)
         {
            §§push(_proxy == null);
            if(!_loc11_)
            {
               §§push(!§§pop());
               if(!_loc11_)
               {
                  if(§§pop())
                  {
                     if(!(_loc11_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc10_ || Boolean(_loc3_))
                        {
                           §§push(_proxy.parent == null);
                           if(_loc11_)
                           {
                           }
                        }
                        addr125:
                        if(this.round)
                        {
                           addr128:
                           loop0:
                           while(true)
                           {
                              §§push(_loc7_);
                              if(!(_loc11_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() - 1);
                                 if(!(_loc11_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(_loc10_)
                                       {
                                       }
                                       addr226:
                                       if(§§pop() > §§pop())
                                       {
                                          _loc6_ = _tweens[_loc7_];
                                          §§push(_loc6_.start);
                                          if(_loc10_ || Boolean(_loc2_))
                                          {
                                             §§push(_loc6_.change);
                                             if(_loc10_ || Boolean(this))
                                             {
                                                §§push(§§pop() * param1);
                                             }
                                             §§push(§§pop() + §§pop());
                                             if(_loc10_ || Boolean(param1))
                                             {
                                                §§push(§§pop());
                                             }
                                          }
                                          _loc2_ = §§pop();
                                          if(_loc10_ || Boolean(param1))
                                          {
                                             _loc6_.target[_loc6_.property] = _loc2_ > 0 ? int(_loc2_ + 0.5) : int(_loc2_ - 0.5);
                                          }
                                          continue;
                                       }
                                       if(_loc10_)
                                       {
                                          _loc5_ = _target.parent.globalToLocal(_target.localToGlobal(_local));
                                          if(!(_loc11_ && Boolean(this)))
                                          {
                                             §§push(_target.x + _point.x - _loc5_.x);
                                             if(!(_loc11_ && Boolean(this)))
                                             {
                                                §§push(§§pop());
                                                if(_loc10_)
                                                {
                                                }
                                                addr286:
                                                _loc4_ = §§pop();
                                                addr285:
                                                if(!_loc11_)
                                                {
                                                   _target.x = _loc3_ > 0 ? int(_loc3_ + 0.5) : int(_loc3_ - 0.5);
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                   }
                                                   addr433:
                                                   _changeFactor = param1;
                                                   if(_loc10_)
                                                   {
                                                   }
                                                   addr513:
                                                   if(_proxySizeData.height != undefined)
                                                   {
                                                      if(!(_loc11_ && Boolean(_loc2_)))
                                                      {
                                                         addr524:
                                                         _proxy.height = _target.height = _proxySizeData.height;
                                                         if(_loc10_ || Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr550);
                                                      }
                                                   }
                                                   _proxy.rotation = _target.rotation = _loc8_;
                                                   addr550:
                                                   _loc5_ = _target.parent.globalToLocal(_target.localToGlobal(_local));
                                                   if(!(_loc11_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(_target.x + _point.x - _loc5_.x);
                                                      if(!(_loc11_ && Boolean(_loc3_)))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc11_)
                                                         {
                                                         }
                                                         addr602:
                                                         _loc4_ = §§pop();
                                                         if(_loc10_)
                                                         {
                                                            if(this.round)
                                                            {
                                                               if(!_loc11_)
                                                               {
                                                                  _proxy.x = _loc3_ > 0 ? int(_loc3_ + 0.5) : int(_loc3_ - 0.5);
                                                                  if(!(_loc11_ && Boolean(param1)))
                                                                  {
                                                                     _proxy.y = _loc4_ > 0 ? int(_loc4_ + 0.5) : int(_loc4_ - 0.5);
                                                                     if(_loc11_)
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            else
                                                            {
                                                               _proxy.x = _loc3_;
                                                               if(!_loc11_)
                                                               {
                                                                  _proxy.y = _loc4_;
                                                                  if(_loc10_)
                                                                  {
                                                                  }
                                                                  §§goto(addr682);
                                                               }
                                                            }
                                                            if(_useAddElement)
                                                            {
                                                               if(!(_loc11_ && Boolean(param1)))
                                                               {
                                                                  §§goto(addr682);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               _proxy.parent.removeChild(_target.parent);
                                                            }
                                                            §§goto(addr682);
                                                         }
                                                      }
                                                      _loc3_ = §§pop();
                                                      if(!_loc11_)
                                                      {
                                                         §§push(_target.y + _point.y - _loc5_.y);
                                                         if(!(_loc11_ && Boolean(param1)))
                                                         {
                                                            §§push(§§pop());
                                                         }
                                                         §§goto(addr602);
                                                      }
                                                   }
                                                   addr682:
                                                   Object(_proxy.parent).removeElement(_target.parent);
                                                   if(_loc11_)
                                                   {
                                                   }
                                                   return;
                                                   addr332:
                                                }
                                             }
                                             _loc3_ = §§pop();
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                §§push(_target.y + _point.y - _loc5_.y);
                                                if(!(_loc11_ && Boolean(param1)))
                                                {
                                                   §§goto(addr285);
                                                }
                                                §§goto(addr286);
                                             }
                                          }
                                          _target.y = _loc4_ > 0 ? int(_loc4_ + 0.5) : int(_loc4_ - 0.5);
                                          §§goto(addr332);
                                       }
                                       §§push(_proxy == null);
                                       if(!(_loc11_ && Boolean(_loc2_)))
                                       {
                                          §§push(!§§pop());
                                          if(!(_loc11_ && Boolean(param1)))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc10_ || Boolean(_loc2_))
                                                {
                                                }
                                             }
                                             addr475:
                                             if(§§pop())
                                             {
                                                if(!_loc11_)
                                                {
                                                   _loc8_ = _target.rotation;
                                                   if(!_loc11_)
                                                   {
                                                      _proxy.rotation = _target.rotation = 0;
                                                      if(!_loc11_)
                                                      {
                                                         addr495:
                                                         if(_proxySizeData.width != undefined)
                                                         {
                                                            if(_loc11_)
                                                            {
                                                            }
                                                            §§goto(addr524);
                                                         }
                                                         §§goto(addr513);
                                                      }
                                                   }
                                                   §§goto(addr513);
                                                }
                                                addr501:
                                                _proxy.width = _target.width = _proxySizeData.width;
                                                if(!_loc11_)
                                                {
                                                   §§goto(addr513);
                                                }
                                                §§goto(addr524);
                                             }
                                             §§goto(addr682);
                                          }
                                       }
                                       §§pop();
                                       if(!_loc11_)
                                       {
                                          §§push(_proxy.parent == null);
                                          if(!_loc11_)
                                          {
                                             §§push(!§§pop());
                                          }
                                          §§goto(addr475);
                                       }
                                       §§goto(addr501);
                                    }
                                    _loc7_ = §§pop();
                                    if(_loc10_)
                                    {
                                       §§push(-1);
                                       if(_loc10_)
                                       {
                                          §§goto(addr226);
                                       }
                                       else
                                       {
                                          while(true)
                                          {
                                             §§push(§§pop());
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                while(true)
                                                {
                                                   _loc7_ = §§pop();
                                                   break loop0;
                                                }
                                                addr391:
                                             }
                                             addr393:
                                             while(§§pop() > §§pop())
                                             {
                                                _loc6_ = _tweens[_loc7_];
                                                _loc6_.target[_loc6_.property] = _loc6_.start + _loc6_.change * param1;
                                                break loop0;
                                             }
                                             if(!_loc11_)
                                             {
                                                _loc5_ = _target.parent.globalToLocal(_target.localToGlobal(_local));
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   _target.x += _point.x - _loc5_.x;
                                                   if(!_loc11_)
                                                   {
                                                      _target.y += _point.y - _loc5_.y;
                                                   }
                                                }
                                                §§goto(addr433);
                                             }
                                          }
                                          addr383:
                                       }
                                       §§goto(addr495);
                                    }
                                    while(true)
                                    {
                                       §§push(§§pop() - 1);
                                       if(_loc10_ || Boolean(_loc3_))
                                       {
                                          while(true)
                                          {
                                             §§push(§§pop());
                                             if(!(_loc11_ && Boolean(this)))
                                             {
                                                §§goto(addr383);
                                             }
                                             §§goto(addr391);
                                          }
                                          addr375:
                                       }
                                       break loop0;
                                    }
                                    addr367:
                                 }
                              }
                              break;
                           }
                           while(true)
                           {
                              §§goto(addr393);
                           }
                        }
                        while(true)
                        {
                           §§push(_loc7_);
                           if(!(_loc11_ && Boolean(param1)))
                           {
                              §§goto(addr367);
                           }
                           §§goto(addr375);
                        }
                     }
                  }
                  addr70:
                  if(§§pop())
                  {
                     if(_loc10_)
                     {
                        addr74:
                        if(_useAddElement)
                        {
                           if(_loc10_ || Boolean(param1))
                           {
                              Object(_proxy.parent).addElement(_target.parent);
                              if(_loc11_ && Boolean(_loc2_))
                              {
                              }
                           }
                        }
                        else
                        {
                           _proxy.parent.addChild(_target.parent);
                           if(_loc11_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr128);
                     }
                  }
               }
            }
            §§push(!§§pop());
            if(!(_loc11_ && Boolean(param1)))
            {
               §§goto(addr70);
            }
            §§goto(addr74);
         }
         if(_target.parent)
         {
            if(_loc10_ || Boolean(_loc3_))
            {
               _loc7_ = int(_tweens.length);
               if(_loc10_)
               {
                  §§goto(addr125);
               }
            }
            §§goto(addr128);
         }
         §§goto(addr433);
      }
      
      override public function killProps(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(_shortRotation);
            if(!(_loc2_ && Boolean(param1)))
            {
               if(§§pop() != null)
               {
                  if(_loc3_)
                  {
                     §§push(_shortRotation);
                     if(!_loc2_)
                     {
                        §§pop().killProps(param1);
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               addr76:
               super.killProps(param1);
               §§goto(addr79);
            }
            addr60:
            if(§§pop().overwriteProps.length == 0)
            {
               if(!_loc2_)
               {
                  param1.shortRotation = true;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               addr79:
               return;
            }
            §§goto(addr76);
         }
         §§goto(addr60);
         §§push(_shortRotation);
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         var container:Sprite;
         var point:Point;
         var target:Object;
         var endX:Number;
         var endY:Number;
         var sp:String;
         var b:Rectangle;
         var tween:TweenLite;
         var m:Matrix;
         var p:String;
         var enumerables:Object;
         var s:Sprite;
         var value:*;
         var short:ShortRotationPlugin;
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc10_)
         {
            §§push(null);
            if(!(_loc10_ && param2))
            {
               §§push(§§pop());
               if(!_loc10_)
               {
                  §§pop().§§slot[4] = §§pop();
                  if(!(_loc10_ && param2))
                  {
                     addr122:
                     §§push(§§newactivation());
                     if(!_loc10_)
                     {
                        §§push(null);
                        if(_loc10_ && Boolean(param3))
                        {
                        }
                        addr65:
                        §§push(§§pop());
                     }
                     §§push(null);
                     if(!_loc10_)
                     {
                        §§pop().§§slot[9] = §§pop();
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           §§push(§§newactivation());
                           if(!_loc10_)
                           {
                              §§push(null);
                              if(_loc9_ || Boolean(param3))
                              {
                              }
                              addr173:
                              §§pop().§§slot[12] = §§pop();
                              if(_loc9_ || param2)
                              {
                                 addr182:
                                 §§push(§§newactivation());
                                 if(!(_loc10_ && Boolean(this)))
                                 {
                                    §§push(NaN);
                                    if(!(_loc10_ && Boolean(param3)))
                                    {
                                       §§pop().§§slot[13] = §§pop();
                                       addr276:
                                       addr275:
                                       if(!_loc10_)
                                       {
                                          §§push(§§newactivation());
                                          if(_loc9_)
                                          {
                                             §§push(NaN);
                                          }
                                       }
                                       if(value.pointIsLocal == true)
                                       {
                                          if(_loc9_ || Boolean(param3))
                                          {
                                             addr287:
                                             _local = value.point.clone();
                                             if(_loc10_)
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          _point = value.point.clone();
                                          if(!_loc10_)
                                          {
                                             addr319:
                                             _local = _target.globalToLocal(_target.parent.localToGlobal(_point));
                                             if(!_loc10_)
                                             {
                                                addr329:
                                                addr330:
                                                if(_classInitted)
                                                {
                                                }
                                                addr369:
                                                §§push(!isNaN(value.width));
                                                if(!(_loc10_ && Boolean(param1)))
                                                {
                                                   §§push(§§pop());
                                                   if(!(_loc10_ && Boolean(param3)))
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(!(_loc10_ && Boolean(this)))
                                                         {
                                                            §§pop();
                                                            addr1656:
                                                            if(_loc9_ || Boolean(param1))
                                                            {
                                                               §§push(!isNaN(value.height));
                                                               if(_loc10_)
                                                               {
                                                               }
                                                               addr1507:
                                                               if(§§pop())
                                                               {
                                                                  addr1615:
                                                                  if(!(_loc10_ && Boolean(param3)))
                                                                  {
                                                                     addr1515:
                                                                     §§push(§§newactivation());
                                                                     if(_loc9_)
                                                                     {
                                                                        addr1518:
                                                                        §§push(§§newactivation());
                                                                        if(!(_loc10_ && Boolean(param1)))
                                                                        {
                                                                           §§goto(addr1557);
                                                                        }
                                                                        §§goto(addr1534);
                                                                     }
                                                                     addr1534:
                                                                     §§push(Number(§§pop().§§slot[12].y));
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§goto(addr1556);
                                                                     }
                                                                     addr1557:
                                                                     if(typeof §§pop().§§slot[12].y == "number")
                                                                     {
                                                                        if(_loc10_)
                                                                        {
                                                                        }
                                                                        addr1562:
                                                                        §§pop().§§slot[3].killVars({
                                                                           "x":true,
                                                                           "y":true
                                                                        },false);
                                                                        addr1561:
                                                                        if(_loc9_ || Boolean(param1))
                                                                        {
                                                                           this.changeFactor = 1;
                                                                           if(_loc9_ || param2)
                                                                           {
                                                                              addr1586:
                                                                              if(!isNaN(endX))
                                                                              {
                                                                                 if(_loc10_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr1593:
                                                                           addTween(_point,"x",_point.x,_point.x + (endX - _target.x),"x");
                                                                           if(_loc10_ && Boolean(param1))
                                                                           {
                                                                           }
                                                                        }
                                                                        addTween(_point,"y",_point.y,_point.y + (endY - _target.y),"y");
                                                                        §§goto(addr1627);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(_target.y + Number(enumerables.y));
                                                                        if(_loc9_ || Boolean(param3))
                                                                        {
                                                                           addr1556:
                                                                           §§push(§§pop());
                                                                        }
                                                                     }
                                                                     §§pop().§§slot[14] = §§pop();
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                     addr1627:
                                                                     if(_loc10_ && Boolean(param1))
                                                                     {
                                                                     }
                                                                     return true;
                                                                     §§push(§§newactivation());
                                                                  }
                                                                  if(!isNaN(endY))
                                                                  {
                                                                     if(_loc9_ || Boolean(param3))
                                                                     {
                                                                     }
                                                                     §§goto(addr1627);
                                                                  }
                                                               }
                                                               §§goto(addr1561);
                                                               §§push(§§newactivation());
                                                            }
                                                            this.changeFactor = 0;
                                                            §§goto(addr1561);
                                                         }
                                                         addr425:
                                                         §§pop();
                                                         if(_loc9_ || param2)
                                                         {
                                                            §§push(_target.parent == null);
                                                            if(_loc9_)
                                                            {
                                                               §§push(!§§pop());
                                                               if(!(_loc10_ && Boolean(param3)))
                                                               {
                                                                  addr447:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc9_ || Boolean(this))
                                                                     {
                                                                        §§push(§§newactivation());
                                                                        if(!_loc10_)
                                                                        {
                                                                           §§pop().§§slot[7] = _target.transform.matrix;
                                                                           if(!(_loc10_ && param2))
                                                                           {
                                                                              §§push(§§newactivation());
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§pop().§§slot[8] = _target.parent.globalToLocal(_target.localToGlobal(new Point(100,100)));
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    _target.width *= 2;
                                                                                    if(_loc9_ || Boolean(param3))
                                                                                    {
                                                                                       §§push(§§newactivation());
                                                                                       if(!(_loc10_ && param2))
                                                                                       {
                                                                                          if(§§pop().§§slot[8].x == _target.parent.globalToLocal(_target.localToGlobal(new Point(100,100))).x)
                                                                                          {
                                                                                             if(_loc9_ || Boolean(this))
                                                                                             {
                                                                                                _proxy = _target;
                                                                                                if(_loc9_ || Boolean(param1))
                                                                                                {
                                                                                                   _target.rotation = 0;
                                                                                                   if(_loc9_)
                                                                                                   {
                                                                                                      _proxySizeData = {};
                                                                                                      if(_loc9_ || Boolean(param1))
                                                                                                      {
                                                                                                         if(!isNaN(value.width))
                                                                                                         {
                                                                                                            if(!(_loc10_ && Boolean(param1)))
                                                                                                            {
                                                                                                               addTween(_proxySizeData,"width",_target.width / 2,value.width,"width");
                                                                                                               if(_loc9_)
                                                                                                               {
                                                                                                               }
                                                                                                               addr1333:
                                                                                                               §§push(§§newactivation());
                                                                                                               if(_loc9_)
                                                                                                               {
                                                                                                                  §§push(§§pop().§§slot[3]);
                                                                                                                  if(!(_loc10_ && param2))
                                                                                                                  {
                                                                                                                     if(§§pop() != null)
                                                                                                                     {
                                                                                                                        if(_loc9_ || Boolean(param1))
                                                                                                                        {
                                                                                                                           §§push(§§newactivation());
                                                                                                                           if(!(_loc10_ && Boolean(param3)))
                                                                                                                           {
                                                                                                                              §§push(§§newactivation());
                                                                                                                              if(!(_loc10_ && Boolean(param3)))
                                                                                                                              {
                                                                                                                                 §§pop().§§slot[12] = §§pop().§§slot[3].vars;
                                                                                                                                 if(_loc9_ || param2)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 §§goto(addr1656);
                                                                                                                              }
                                                                                                                              §§goto(addr1534);
                                                                                                                           }
                                                                                                                           addr1470:
                                                                                                                           §§push(§§newactivation());
                                                                                                                           if(_loc9_)
                                                                                                                           {
                                                                                                                              §§push(Number(§§pop().§§slot[12].x));
                                                                                                                              if(!_loc10_)
                                                                                                                              {
                                                                                                                                 addr1490:
                                                                                                                                 §§push(§§pop());
                                                                                                                                 if(_loc10_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                                 §§goto(addr1557);
                                                                                                                              }
                                                                                                                              addr1493:
                                                                                                                              §§pop().§§slot[13] = §§pop();
                                                                                                                              if(_loc10_)
                                                                                                                              {
                                                                                                                              }
                                                                                                                              §§goto(addr1515);
                                                                                                                           }
                                                                                                                           §§goto(addr1534);
                                                                                                                        }
                                                                                                                        §§push("x");
                                                                                                                        if(_loc9_ || Boolean(param3))
                                                                                                                        {
                                                                                                                           §§push(§§newactivation());
                                                                                                                           if(!(_loc10_ && param2))
                                                                                                                           {
                                                                                                                              §§push(§§pop() in §§pop().§§slot[12]);
                                                                                                                              if(_loc10_)
                                                                                                                              {
                                                                                                                              }
                                                                                                                              addr1417:
                                                                                                                              if(§§pop())
                                                                                                                              {
                                                                                                                                 if(_loc9_ || param2)
                                                                                                                                 {
                                                                                                                                    addr1425:
                                                                                                                                    §§push("x");
                                                                                                                                    if(_loc9_ || Boolean(this))
                                                                                                                                    {
                                                                                                                                    }
                                                                                                                                    addr1498:
                                                                                                                                    §§push(§§pop() in enumerables);
                                                                                                                                    if(_loc9_ || param2)
                                                                                                                                    {
                                                                                                                                       §§goto(addr1507);
                                                                                                                                    }
                                                                                                                                    §§goto(addr1561);
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                           addr1413:
                                                                                                                           §§push(§§pop() in §§pop().§§slot[12]);
                                                                                                                           if(_loc9_)
                                                                                                                           {
                                                                                                                              §§goto(addr1417);
                                                                                                                           }
                                                                                                                           §§goto(addr1561);
                                                                                                                        }
                                                                                                                        §§push(§§newactivation());
                                                                                                                        if(_loc9_)
                                                                                                                        {
                                                                                                                           addr1436:
                                                                                                                           §§push(§§pop() in §§pop().§§slot[12]);
                                                                                                                           if(_loc10_)
                                                                                                                           {
                                                                                                                           }
                                                                                                                           §§goto(addr1561);
                                                                                                                        }
                                                                                                                        §§goto(addr1498);
                                                                                                                     }
                                                                                                                     §§goto(addr1561);
                                                                                                                  }
                                                                                                                  §§goto(addr1562);
                                                                                                               }
                                                                                                               §§push(§§newactivation());
                                                                                                               if(_loc9_ || Boolean(param1))
                                                                                                               {
                                                                                                                  §§push(typeof §§pop().§§slot[12].x);
                                                                                                                  if(_loc9_)
                                                                                                                  {
                                                                                                                     §§push("number");
                                                                                                                     if(_loc9_)
                                                                                                                     {
                                                                                                                        if(§§pop() == §§pop())
                                                                                                                        {
                                                                                                                           if(_loc9_ || param2)
                                                                                                                           {
                                                                                                                              §§goto(addr1470);
                                                                                                                           }
                                                                                                                           §§goto(addr1518);
                                                                                                                        }
                                                                                                                        else
                                                                                                                        {
                                                                                                                           §§push(_target.x + Number(enumerables.x));
                                                                                                                           if(!_loc10_)
                                                                                                                           {
                                                                                                                              §§goto(addr1490);
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§goto(addr1493);
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                               §§goto(addr1557);
                                                                                                            }
                                                                                                            addr707:
                                                                                                            Object(_proxy.parent).addElement(container);
                                                                                                            if(_loc9_ || Boolean(param3))
                                                                                                            {
                                                                                                               addr729:
                                                                                                               _target = s;
                                                                                                               if(_loc9_)
                                                                                                               {
                                                                                                                  §§push(§§newactivation());
                                                                                                                  if(!(_loc10_ && Boolean(this)))
                                                                                                                  {
                                                                                                                     §§pop().§§slot[10].graphics.beginFill(255,0.4);
                                                                                                                     if(_loc10_)
                                                                                                                     {
                                                                                                                     }
                                                                                                                     §§goto(addr1333);
                                                                                                                  }
                                                                                                                  §§goto(addr1562);
                                                                                                               }
                                                                                                               §§goto(addr1656);
                                                                                                               addr721:
                                                                                                            }
                                                                                                            §§push("y");
                                                                                                            if(!_loc10_)
                                                                                                            {
                                                                                                               §§push(§§newactivation());
                                                                                                               if(!_loc10_)
                                                                                                               {
                                                                                                                  §§goto(addr1413);
                                                                                                               }
                                                                                                               §§goto(addr1436);
                                                                                                            }
                                                                                                            §§goto(addr1498);
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr1615);
                                                                                                   }
                                                                                                   §§goto(addr1593);
                                                                                                }
                                                                                                addr780:
                                                                                                §§push(§§newactivation());
                                                                                                if(_loc9_ || Boolean(this))
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr1333);
                                                                                             }
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             _target.width /= 2;
                                                                                             if(!(_loc10_ && Boolean(param1)))
                                                                                             {
                                                                                                _target.transform.matrix = m;
                                                                                                if(_loc10_ && Boolean(param1))
                                                                                                {
                                                                                                }
                                                                                                addr1443:
                                                                                                §§push(§§newactivation());
                                                                                                if(!_loc10_)
                                                                                                {
                                                                                                   §§goto(addr1333);
                                                                                                }
                                                                                                §§goto(addr1470);
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1562);
                                                                                       }
                                                                                       §§goto(addr1515);
                                                                                    }
                                                                                    addr658:
                                                                                    §§push(§§newactivation());
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       §§pop().§§slot[11].addChild(s);
                                                                                       if(_loc9_ || Boolean(param1))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr1562);
                                                                                 }
                                                                                 §§push(§§newactivation());
                                                                                 if(!(_loc10_ && param2))
                                                                                 {
                                                                                    addr680:
                                                                                    §§pop().§§slot[11].visible = false;
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       _useAddElement = Boolean(_isFlex && _proxy.parent.hasOwnProperty("addElement"));
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          §§push(_useAddElement);
                                                                                          if(!_loc10_)
                                                                                          {
                                                                                             addr704:
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(!_loc10_)
                                                                                                {
                                                                                                   §§goto(addr707);
                                                                                                }
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                _proxy.parent.addChild(container);
                                                                                                if(!_loc10_)
                                                                                                {
                                                                                                   §§goto(addr729);
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       addr793:
                                                                                       _proxy.width /= 2;
                                                                                       if(!(_loc10_ && Boolean(this)))
                                                                                       {
                                                                                          §§push(§§newactivation());
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             §§pop().§§slot[10].transform.matrix = _target.transform.matrix = m;
                                                                                             if(!_loc10_)
                                                                                             {
                                                                                                addr830:
                                                                                             }
                                                                                             §§goto(addr1507);
                                                                                          }
                                                                                          §§goto(addr1470);
                                                                                       }
                                                                                       §§goto(addr1562);
                                                                                    }
                                                                                    §§goto(addr1593);
                                                                                 }
                                                                                 §§goto(addr1333);
                                                                              }
                                                                              addr758:
                                                                              §§pop().§§slot[10].graphics.drawRect(b.x,b.y,b.width,b.height);
                                                                              if(_loc9_ || param2)
                                                                              {
                                                                                 §§goto(addr780);
                                                                              }
                                                                              §§goto(addr1586);
                                                                           }
                                                                           addr1496:
                                                                           §§goto(addr1498);
                                                                           §§push("y");
                                                                        }
                                                                        §§pop().§§slot[10].graphics.endFill();
                                                                        if(_loc9_)
                                                                        {
                                                                           §§goto(addr793);
                                                                        }
                                                                        §§goto(addr830);
                                                                     }
                                                                     §§push(§§newactivation());
                                                                     if(_loc9_ || param2)
                                                                     {
                                                                        §§goto(addr758);
                                                                     }
                                                                     §§goto(addr1515);
                                                                  }
                                                                  var _loc5_:int = 0;
                                                                  if(_loc9_)
                                                                  {
                                                                     var _loc6_:* = value;
                                                                     if(!(_loc10_ && Boolean(param1)))
                                                                     {
                                                                        while(§§hasnext(_loc6_,_loc5_))
                                                                        {
                                                                           §§push(§§newactivation());
                                                                           if(_loc9_ || Boolean(param1))
                                                                           {
                                                                              §§pop().§§slot[4] = §§nextname(_loc5_,_loc6_);
                                                                              if(_loc9_)
                                                                              {
                                                                                 §§push(§§newactivation());
                                                                                 if(_loc9_ || Boolean(this))
                                                                                 {
                                                                                    §§push(§§pop().§§slot[4]);
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       addr1132:
                                                                                       §§push("point");
                                                                                       if(!(_loc10_ && Boolean(param3)))
                                                                                       {
                                                                                          §§push(§§pop() == §§pop());
                                                                                          if(!(_loc10_ && param2))
                                                                                          {
                                                                                             §§push(§§pop());
                                                                                             if(!_loc10_)
                                                                                             {
                                                                                                if(!§§pop())
                                                                                                {
                                                                                                   if(_loc9_)
                                                                                                   {
                                                                                                      §§pop();
                                                                                                      if(!_loc10_)
                                                                                                      {
                                                                                                         §§push(§§newactivation());
                                                                                                         if(!_loc10_)
                                                                                                         {
                                                                                                            §§push(§§pop().§§slot[4]);
                                                                                                            if(!(_loc10_ && Boolean(this)))
                                                                                                            {
                                                                                                               addr1091:
                                                                                                               §§push("pointIsLocal");
                                                                                                               if(_loc9_ || Boolean(this))
                                                                                                               {
                                                                                                                  §§push(§§pop() == §§pop());
                                                                                                                  if(_loc10_ && Boolean(this))
                                                                                                                  {
                                                                                                                  }
                                                                                                                  addr1274:
                                                                                                                  §§push(§§pop());
                                                                                                               }
                                                                                                               §§push(§§pop() == §§pop());
                                                                                                               if(_loc9_ || Boolean(this))
                                                                                                               {
                                                                                                                  §§push(§§pop());
                                                                                                                  if(!(_loc10_ && Boolean(param3)))
                                                                                                                  {
                                                                                                                     if(!§§pop())
                                                                                                                     {
                                                                                                                        if(_loc10_ && Boolean(param3))
                                                                                                                        {
                                                                                                                        }
                                                                                                                        §§goto(addr1274);
                                                                                                                     }
                                                                                                                     addr1135:
                                                                                                                     if(§§pop())
                                                                                                                     {
                                                                                                                        if(_loc9_ || param2)
                                                                                                                        {
                                                                                                                           addTween(_point,p,_point[p],value[p],p);
                                                                                                                           if(!_loc9_)
                                                                                                                           {
                                                                                                                              addr1208:
                                                                                                                              this.overwriteProps[this.overwriteProps.length] = "scaleX";
                                                                                                                              if(_loc9_ || param2)
                                                                                                                              {
                                                                                                                                 this.overwriteProps[this.overwriteProps.length] = "scaleY";
                                                                                                                                 if(_loc9_ || Boolean(param1))
                                                                                                                                 {
                                                                                                                                    addr1236:
                                                                                                                                    continue;
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                        }
                                                                                                                        continue;
                                                                                                                     }
                                                                                                                     §§push(§§newactivation());
                                                                                                                     if(!_loc10_)
                                                                                                                     {
                                                                                                                        addr1165:
                                                                                                                        §§push(§§pop().§§slot[4]);
                                                                                                                        if(_loc9_ || Boolean(this))
                                                                                                                        {
                                                                                                                           addr1271:
                                                                                                                           §§push("scale");
                                                                                                                           if(_loc9_)
                                                                                                                           {
                                                                                                                              if(§§pop() == §§pop())
                                                                                                                              {
                                                                                                                                 if(!_loc10_)
                                                                                                                                 {
                                                                                                                                    addr1179:
                                                                                                                                    addTween(_target,"scaleX",_target.scaleX,value.scale,"scaleX");
                                                                                                                                    if(_loc9_)
                                                                                                                                    {
                                                                                                                                    }
                                                                                                                                    addr1281:
                                                                                                                                    §§push(_proxy == null);
                                                                                                                                    if(_loc10_ && Boolean(param3))
                                                                                                                                    {
                                                                                                                                    }
                                                                                                                                    addr1292:
                                                                                                                                    if(§§pop())
                                                                                                                                    {
                                                                                                                                       if(!_loc10_)
                                                                                                                                       {
                                                                                                                                          continue;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    else
                                                                                                                                    {
                                                                                                                                       addTween(_target,p,_target[p],value[p],p);
                                                                                                                                       if(!_loc9_)
                                                                                                                                       {
                                                                                                                                          continue;
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              else
                                                                                                                              {
                                                                                                                                 §§push(§§newactivation());
                                                                                                                                 if(_loc10_)
                                                                                                                                 {
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              addr1269:
                                                                                                                              §§push(§§pop().§§slot[4]);
                                                                                                                           }
                                                                                                                           §§push(§§pop() == §§pop());
                                                                                                                           if(!_loc10_)
                                                                                                                           {
                                                                                                                              §§goto(addr1274);
                                                                                                                           }
                                                                                                                        }
                                                                                                                        §§push("width");
                                                                                                                        if(_loc9_)
                                                                                                                        {
                                                                                                                           addr1246:
                                                                                                                           §§push(§§pop() == §§pop());
                                                                                                                           if(_loc10_ && param2)
                                                                                                                           {
                                                                                                                           }
                                                                                                                           §§goto(addr1292);
                                                                                                                        }
                                                                                                                        §§goto(addr1271);
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                               §§pop();
                                                                                                               if(_loc9_ || param2)
                                                                                                               {
                                                                                                                  addr1123:
                                                                                                                  §§push(§§newactivation());
                                                                                                                  if(!_loc10_)
                                                                                                                  {
                                                                                                                     §§push(§§pop().§§slot[4]);
                                                                                                                     if(_loc9_)
                                                                                                                     {
                                                                                                                        §§push("y");
                                                                                                                        if(_loc9_)
                                                                                                                        {
                                                                                                                        }
                                                                                                                        §§goto(addr1271);
                                                                                                                     }
                                                                                                                  }
                                                                                                                  §§goto(addr1165);
                                                                                                               }
                                                                                                            }
                                                                                                            addr1270:
                                                                                                            §§goto(addr1271);
                                                                                                            §§push("height");
                                                                                                         }
                                                                                                      }
                                                                                                      addTween(_target,"scaleY",_target.scaleY,value.scale,"scaleY");
                                                                                                      if(!(_loc9_ || param2))
                                                                                                      {
                                                                                                         continue;
                                                                                                      }
                                                                                                      §§goto(addr1208);
                                                                                                   }
                                                                                                   §§push(§§pop());
                                                                                                   if(_loc9_)
                                                                                                   {
                                                                                                      if(!§§pop())
                                                                                                      {
                                                                                                         if(!(_loc10_ && param2))
                                                                                                         {
                                                                                                            addr1265:
                                                                                                            §§pop();
                                                                                                            if(_loc10_)
                                                                                                            {
                                                                                                               continue;
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr1274);
                                                                                                   }
                                                                                                }
                                                                                                if(§§pop())
                                                                                                {
                                                                                                   if(_loc10_ && Boolean(param1))
                                                                                                   {
                                                                                                   }
                                                                                                   continue;
                                                                                                }
                                                                                                §§push(§§newactivation());
                                                                                                if(_loc10_ && Boolean(this))
                                                                                                {
                                                                                                }
                                                                                                addr1075:
                                                                                                §§push(§§pop().§§slot[4]);
                                                                                                if(_loc10_ && Boolean(param1))
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr1165);
                                                                                             }
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(_loc9_)
                                                                                                {
                                                                                                   §§pop();
                                                                                                   if(_loc10_)
                                                                                                   {
                                                                                                      continue;
                                                                                                   }
                                                                                                   §§goto(addr1281);
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1281);
                                                                                          §§push(!§§pop());
                                                                                       }
                                                                                       §§push(§§pop() == §§pop());
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          §§goto(addr1135);
                                                                                       }
                                                                                       §§goto(addr1265);
                                                                                    }
                                                                                    §§push("x");
                                                                                    if(_loc9_ || param2)
                                                                                    {
                                                                                       §§goto(addr1091);
                                                                                    }
                                                                                    §§goto(addr1246);
                                                                                 }
                                                                                 addr1240:
                                                                                 §§push(§§pop().§§slot[4]);
                                                                                 if(!_loc10_)
                                                                                 {
                                                                                    §§goto(addr1165);
                                                                                 }
                                                                                 §§goto(addr1270);
                                                                              }
                                                                              addr1268:
                                                                              §§goto(addr1269);
                                                                              §§push(§§newactivation());
                                                                           }
                                                                           §§push(§§pop().§§slot[4]);
                                                                           if(!(_loc10_ && param2))
                                                                           {
                                                                              §§push("shortRotation");
                                                                              if(!(_loc10_ && param2))
                                                                              {
                                                                                 if(§§pop() == §§pop())
                                                                                 {
                                                                                    if(_loc9_)
                                                                                    {
                                                                                       _shortRotation = new ShortRotationPlugin();
                                                                                       if(!_loc10_)
                                                                                       {
                                                                                          _shortRotation.onInitTween(_target,value[p],tween);
                                                                                          if(!(_loc10_ && Boolean(param3)))
                                                                                          {
                                                                                             addTween(_shortRotation,"changeFactor",0,1,"shortRotation");
                                                                                             if(!(_loc10_ && param2))
                                                                                             {
                                                                                                var _loc7_:int = 0;
                                                                                                if(!_loc10_)
                                                                                                {
                                                                                                   var _loc8_:* = value[p];
                                                                                                   if(!_loc10_)
                                                                                                   {
                                                                                                      for(sp in _loc8_)
                                                                                                      {
                                                                                                         if(!_loc9_)
                                                                                                         {
                                                                                                            continue;
                                                                                                         }
                                                                                                      }
                                                                                                      addr1055:
                                                                                                   }
                                                                                                   while(true)
                                                                                                   {
                                                                                                      this.overwriteProps[this.overwriteProps.length] = sp;
                                                                                                      §§goto(addr1055);
                                                                                                   }
                                                                                                }
                                                                                                if(!(_loc10_ && Boolean(this)))
                                                                                                {
                                                                                                   continue;
                                                                                                }
                                                                                                §§goto(addr1268);
                                                                                             }
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§goto(addr1179);
                                                                                          }
                                                                                          §§goto(addr1179);
                                                                                       }
                                                                                       §§goto(addr1236);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§goto(addr1123);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(§§newactivation());
                                                                                    if(!(_loc10_ && param2))
                                                                                    {
                                                                                       §§goto(addr1075);
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1240);
                                                                              }
                                                                              §§goto(addr1132);
                                                                           }
                                                                           §§goto(addr1270);
                                                                        }
                                                                        addr1322:
                                                                     }
                                                                     while(true)
                                                                     {
                                                                        this.overwriteProps[this.overwriteProps.length] = p;
                                                                        §§goto(addr1322);
                                                                     }
                                                                  }
                                                                  if(!(_loc10_ && param2))
                                                                  {
                                                                     §§goto(addr1333);
                                                                  }
                                                                  §§goto(addr1562);
                                                               }
                                                               addr1401:
                                                               if(!§§pop())
                                                               {
                                                                  if(_loc10_)
                                                                  {
                                                                  }
                                                                  §§goto(addr1507);
                                                               }
                                                               §§goto(addr1417);
                                                            }
                                                            if(§§pop())
                                                            {
                                                               if(_loc9_)
                                                               {
                                                                  §§goto(addr1443);
                                                               }
                                                               §§goto(addr1656);
                                                            }
                                                            §§goto(addr1496);
                                                         }
                                                         if(!isNaN(value.height))
                                                         {
                                                            if(_loc9_)
                                                            {
                                                               addTween(_proxySizeData,"height",_target.height,value.height,"height");
                                                               if(_loc10_ && param2)
                                                               {
                                                               }
                                                               §§goto(addr1425);
                                                            }
                                                            §§goto(addr830);
                                                         }
                                                         §§push(§§newactivation());
                                                         if(!(_loc10_ && param2))
                                                         {
                                                            §§pop().§§slot[9] = _target.getBounds(_target);
                                                            if(!_loc10_)
                                                            {
                                                               §§push(§§newactivation());
                                                               if(!_loc10_)
                                                               {
                                                                  §§pop().§§slot[10] = new Sprite();
                                                                  if(!_loc10_)
                                                                  {
                                                                     §§push(§§newactivation());
                                                                     if(_loc9_)
                                                                     {
                                                                        if(_isFlex)
                                                                        {
                                                                           if(_loc9_ || Boolean(param3))
                                                                           {
                                                                              §§push(new (getDefinitionByName("mx.core.UIComponent"))());
                                                                           }
                                                                           §§goto(addr1333);
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(new Sprite());
                                                                        }
                                                                        §§pop().§§slot[11] = §§pop();
                                                                        if(!(_loc10_ && Boolean(param1)))
                                                                        {
                                                                           §§goto(addr658);
                                                                        }
                                                                        §§goto(addr1443);
                                                                     }
                                                                     §§goto(addr1518);
                                                                  }
                                                                  §§goto(addr721);
                                                               }
                                                               §§goto(addr1562);
                                                            }
                                                            §§goto(addr1496);
                                                         }
                                                         §§goto(addr680);
                                                      }
                                                      §§push(§§pop());
                                                      if(_loc10_ && Boolean(param1))
                                                      {
                                                      }
                                                      §§goto(addr1401);
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc9_)
                                                      {
                                                         §§goto(addr425);
                                                      }
                                                      §§goto(addr704);
                                                   }
                                                   §§goto(addr447);
                                                }
                                                §§pop();
                                                if(!_loc10_)
                                                {
                                                   §§goto(addr707);
                                                }
                                                §§goto(addr1615);
                                             }
                                          }
                                       }
                                       try
                                       {
                                          addr331:
                                          _isFlex = Boolean(getDefinitionByName("mx.managers.SystemManager"));
                                          if(_loc9_)
                                          {
                                             addr359:
                                             _classInitted = true;
                                             if(!(_loc10_ && Boolean(param3)))
                                             {
                                                §§goto(addr369);
                                             }
                                             §§goto(addr729);
                                          }
                                          §§goto(addr1333);
                                       }
                                       catch(e:Error)
                                       {
                                          if(_loc9_)
                                          {
                                             _isFlex = false;
                                          }
                                          §§goto(addr359);
                                       }
                                       §§goto(addr1562);
                                    }
                                    §§pop().§§slot[14] = §§pop();
                                    if(!_loc10_)
                                    {
                                       §§push(§§newactivation());
                                       if(!(_loc10_ && Boolean(param3)))
                                       {
                                          §§pop().§§slot[1] = param1;
                                          if(_loc10_)
                                          {
                                          }
                                          §§goto(addr287);
                                       }
                                       §§goto(addr276);
                                    }
                                    §§push(§§newactivation());
                                    if(_loc10_ && Boolean(this))
                                    {
                                    }
                                 }
                                 §§pop().§§slot[2] = param2;
                                 if(_loc9_)
                                 {
                                    addr232:
                                    §§push(§§newactivation());
                                    if(_loc10_)
                                    {
                                    }
                                    §§goto(addr276);
                                 }
                              }
                              _point = _target.parent.globalToLocal(_target.localToGlobal(_local));
                              if(_loc10_ && Boolean(param1))
                              {
                              }
                              §§goto(addr331);
                           }
                           addr235:
                           §§pop().§§slot[3] = param3;
                           if(_loc9_)
                           {
                              §§push(§§newactivation());
                              if(_loc9_)
                              {
                              }
                              §§goto(addr276);
                           }
                           §§goto(addr275);
                        }
                        §§goto(addr329);
                     }
                     §§pop().§§slot[10] = §§pop();
                     if(!(_loc10_ && Boolean(param1)))
                     {
                        §§push(§§newactivation());
                        if(_loc9_ || param2)
                        {
                           §§push(null);
                           if(_loc9_)
                           {
                              addr165:
                              §§pop().§§slot[11] = §§pop();
                              if(_loc9_)
                              {
                              }
                              §§goto(addr182);
                           }
                           §§goto(addr173);
                        }
                        §§goto(addr235);
                     }
                     §§push(§§newactivation());
                     if(_loc9_)
                     {
                        addr172:
                        §§goto(addr173);
                        §§push(null);
                     }
                     §§goto(addr182);
                  }
                  addr94:
                  §§push(§§newactivation());
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     §§push(null);
                     if(_loc9_)
                     {
                        §§pop().§§slot[8] = §§pop();
                        if(_loc9_ || param2)
                        {
                           §§push(§§newactivation());
                           if(_loc9_ || param2)
                           {
                              §§goto(addr122);
                           }
                           §§goto(addr235);
                        }
                        §§goto(addr232);
                     }
                     §§goto(addr165);
                  }
                  §§goto(addr172);
               }
               §§pop().§§slot[6] = §§pop();
               if(!(_loc10_ && param2))
               {
                  §§push(§§newactivation());
                  if(!_loc10_)
                  {
                     §§push(null);
                     if(_loc9_ || Boolean(this))
                     {
                        §§pop().§§slot[7] = §§pop();
                        if(!(_loc10_ && Boolean(param3)))
                        {
                           §§goto(addr94);
                        }
                        §§goto(addr331);
                     }
                     §§goto(addr173);
                  }
                  §§goto(addr182);
               }
               §§goto(addr319);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc9_ || param2)
            {
               §§push(§§newactivation());
               if(!_loc10_)
               {
                  §§push(null);
                  if(!_loc10_)
                  {
                     §§goto(addr65);
                  }
                  §§goto(addr173);
               }
               §§goto(addr276);
            }
            §§goto(addr331);
         }
         §§push(§§pop().§§slot[2].point is Point);
         if(_loc9_ || Boolean(param3))
         {
            if(!§§pop())
            {
               if(_loc9_)
               {
                  §§push(false);
                  if(_loc9_ || Boolean(this))
                  {
                     return §§pop();
                  }
               }
            }
            else
            {
               _target = target as DisplayObject;
               if(!_loc10_)
               {
                  §§goto(addr276);
               }
               §§goto(addr173);
            }
            §§goto(addr331);
         }
         §§goto(addr330);
      }
   }
}

