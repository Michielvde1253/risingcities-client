package com.baseoneonline.flash.tile
{
   import com.baseoneonline.flash.astar.IAStarSearchable;
   import com.baseoneonline.flash.geom.IntPoint;
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import mx.core.FlexGlobals;
   import net.bigpoint.as3toolbox.pathwalkmanager.path.Terrain;
   import net.bigpoint.util.RandomUtilities;
   
   public class AStarTileMap implements IAStarSearchable
   {
      private var width:int;
      
      private var height:int;
      
      private var map:Array;
      
      private var _usableTiles:Dictionary;
      
      private var _debugFields:Dictionary;
      
      private var _debugTerrains:Boolean = false;
      
      public function AStarTileMap(param1:int, param2:int)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super();
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr80);
         }
         this.width = param1;
         if(!_loc3_)
         {
            this.height = param2;
            if(_loc4_ || Boolean(this))
            {
               if(this._debugTerrains)
               {
                  if(_loc4_)
                  {
                  }
               }
               addr66:
               this._usableTiles = new Dictionary(true);
               if(_loc4_ || Boolean(param2))
               {
                  addr78:
                  this.initialize();
               }
            }
            this._debugFields = new Dictionary(true);
            if(!_loc3_)
            {
               §§goto(addr66);
            }
            §§goto(addr78);
         }
         addr80:
      }
      
      public function getWidth() : int
      {
         return this.width;
      }
      
      public function getHeight() : int
      {
         return this.height;
      }
      
      public function initialize() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = 0;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            this.map = new Array(this.width);
         }
         var _loc1_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc1_);
            loop1:
            while(true)
            {
               §§push(this.width);
               loop2:
               while(§§pop() < §§pop())
               {
                  §§push(this.map);
                  if(!_loc4_)
                  {
                     §§push(_loc1_);
                     if(!_loc4_)
                     {
                        §§pop()[§§pop()] = new Array(this.height);
                        if(!_loc4_)
                        {
                           §§push(0);
                           if(_loc3_)
                           {
                              _loc2_ = §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr83:
                                 do
                                 {
                                    §§push(_loc2_);
                                 }
                                 while(!(_loc4_ && Boolean(_loc2_)));
                                 
                                 continue loop1;
                                 addr83:
                              }
                              while(true)
                              {
                                 _loc2_++;
                                 if(!_loc4_)
                                 {
                                    §§goto(addr83);
                                 }
                                 break;
                              }
                              addr80:
                           }
                           while(true)
                           {
                              §§push(this.height);
                              if(!(_loc3_ || Boolean(_loc2_)))
                              {
                                 break;
                              }
                              if(§§pop() >= §§pop())
                              {
                                 if(_loc4_)
                                 {
                                 }
                                 break loop2;
                              }
                              §§push(this.map);
                           }
                           continue;
                        }
                        _loc1_++;
                        if(!_loc3_)
                        {
                           break;
                        }
                        continue loop0;
                     }
                     while(true)
                     {
                        §§pop()[§§pop()][_loc2_] = new AStarTile(new Vector.<String>());
                        if(!_loc4_)
                        {
                           §§goto(addr80);
                        }
                        §§goto(addr83);
                     }
                     addr69:
                  }
                  while(true)
                  {
                     §§goto(addr69);
                  }
               }
               return;
            }
         }
      }
      
      public function getTile(param1:int, param2:int) : AStarTile
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(!this.isOutOfBounds(param1,param2))
            {
               if(_loc4_)
               {
                  return this.map[param1][param2];
               }
            }
         }
         return null;
      }
      
      public function setUseable(param1:int, param2:int, param3:String) : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc4_:IntPoint = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:Sprite = null;
         var _loc9_:Sprite = null;
         var _loc10_:Sprite = null;
         if(!_loc14_)
         {
            if(this.isOutOfBounds(param1,param2))
            {
            }
            §§goto(addr592);
         }
         _loc4_ = new IntPoint(param1,param2);
         if(!_loc14_)
         {
            §§push(-1);
            if(_loc13_ || Boolean(param3))
            {
               _loc5_ = §§pop();
               if(_loc13_)
               {
                  addr255:
                  if(param3)
                  {
                     if(!_loc14_)
                     {
                        if(this._debugFields)
                        {
                           if(_loc14_)
                           {
                           }
                           addr82:
                           §§push(0);
                        }
                     }
                  }
                  if(!this._usableTiles[param3])
                  {
                     if(_loc13_)
                     {
                        this._usableTiles[param3] = new Vector.<IntPoint>();
                        if(_loc13_)
                        {
                        }
                        loop0:
                        while(true)
                        {
                           §§push(_loc4_.y);
                           if(!_loc14_)
                           {
                              §§push(§§pop() == this._usableTiles[param3][_loc6_].y);
                              loop1:
                              while(true)
                              {
                                 if(!§§pop())
                                 {
                                    _loc6_++;
                                    if(!_loc14_)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc6_);
                                          if(!_loc14_)
                                          {
                                             while(true)
                                             {
                                                if(§§pop() >= this._usableTiles[param3].length)
                                                {
                                                   if(!(_loc14_ && Boolean(this)))
                                                   {
                                                      break;
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(_loc4_.x);
                                                   if(_loc14_ && Boolean(param1))
                                                   {
                                                      continue;
                                                   }
                                                   §§push(§§pop() == this._usableTiles[param3][_loc6_].x);
                                                   if(_loc13_ || Boolean(this))
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         continue loop1;
                                                      }
                                                      if(_loc14_)
                                                      {
                                                         continue loop1;
                                                      }
                                                   }
                                                   §§pop();
                                                   if(!_loc14_)
                                                   {
                                                      continue loop0;
                                                   }
                                                   §§goto(addr352);
                                                }
                                                §§goto(addr489);
                                             }
                                             addr381:
                                             §§push(param3);
                                             if(!(_loc14_ && Boolean(this)))
                                             {
                                                if(!§§pop())
                                                {
                                                   §§push(_loc5_);
                                                   break;
                                                }
                                                if(_loc13_)
                                                {
                                                   §§push(_loc5_);
                                                   if(_loc14_ && Boolean(param2))
                                                   {
                                                      break;
                                                   }
                                                   §§goto(addr400);
                                                }
                                                §§goto(addr468);
                                             }
                                             §§push(Terrain.TYPE_ALL_TERRAINS);
                                             if(_loc13_)
                                             {
                                                if(§§pop() != §§pop())
                                                {
                                                   if(_loc13_ || Boolean(param2))
                                                   {
                                                      addr434:
                                                      this._usableTiles[Terrain.TYPE_ALL_TERRAINS].push(_loc4_);
                                                      if(!(_loc14_ && Boolean(this)))
                                                      {
                                                         break loop1;
                                                      }
                                                   }
                                                   §§goto(addr504);
                                                }
                                                break loop1;
                                             }
                                             §§goto(addr468);
                                             §§goto(addr400);
                                          }
                                          break;
                                       }
                                       addr365:
                                       §§goto(addr451);
                                       §§push(-1);
                                       addr365:
                                    }
                                    break;
                                 }
                                 if(!_loc14_)
                                 {
                                    §§push(_loc6_);
                                    if(!_loc14_)
                                    {
                                       §§push(§§pop());
                                       if(!_loc14_)
                                       {
                                          break loop0;
                                       }
                                       §§push(-1);
                                       if(!(_loc14_ && Boolean(this)))
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(_loc14_)
                                             {
                                                addr454:
                                                this._usableTiles[param3].splice(_loc5_,1);
                                                if(_loc13_ || Boolean(this))
                                                {
                                                   if(param3 != Terrain.TYPE_ALL_TERRAINS)
                                                   {
                                                      if(_loc14_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          break;
                                       }
                                       if(§§pop() != §§pop())
                                       {
                                          if(!_loc14_)
                                          {
                                             §§goto(addr454);
                                          }
                                          §§goto(addr504);
                                       }
                                       AStarTile(this.map[param1][param2]).addType(param3);
                                       if(_loc13_)
                                       {
                                       }
                                       §§goto(addr504);
                                    }
                                    break loop0;
                                 }
                                 if(this._debugFields)
                                 {
                                    addr504:
                                    _loc9_ = this._debugFields[param3];
                                    if(_loc9_)
                                    {
                                       _loc10_ = new Sprite();
                                       _loc10_.name = "cell" + param1 + "_" + param2;
                                       if(!_loc14_)
                                       {
                                          _loc10_.x = param1 * 10;
                                          if(_loc13_ || Boolean(param3))
                                          {
                                             _loc10_.y = param2 * 10;
                                             if(_loc13_ || Boolean(param2))
                                             {
                                                _loc10_.graphics.beginFill(0,1);
                                                if(!_loc14_)
                                                {
                                                   _loc10_.graphics.drawRect(0,0,10,10);
                                                   if(_loc14_ && Boolean(param1))
                                                   {
                                                   }
                                                   addr589:
                                                   _loc9_.addChild(_loc10_);
                                                }
                                             }
                                          }
                                          _loc10_.graphics.endFill();
                                          if(!(_loc14_ && Boolean(param3)))
                                          {
                                             §§goto(addr589);
                                          }
                                       }
                                    }
                                    §§goto(addr592);
                                 }
                                 addr592:
                                 return;
                                 this._usableTiles[Terrain.TYPE_ALL_TERRAINS].splice(_loc5_,1);
                                 if(_loc13_)
                                 {
                                    §§goto(addr400);
                                 }
                                 §§goto(addr504);
                              }
                              addr448:
                              §§goto(addr400);
                           }
                           break;
                        }
                        addr358:
                        _loc5_ = §§pop();
                        if(_loc14_)
                        {
                        }
                        §§goto(addr381);
                     }
                     this._usableTiles[param3].push(_loc4_);
                     if(_loc13_)
                     {
                        §§push(param3);
                        if(!_loc14_)
                        {
                           §§goto(addr381);
                        }
                        else
                        {
                           §§goto(addr468);
                        }
                     }
                     §§goto(addr434);
                  }
                  if(!this._usableTiles[Terrain.TYPE_ALL_TERRAINS])
                  {
                     if(_loc13_)
                     {
                        this._usableTiles[Terrain.TYPE_ALL_TERRAINS] = new Vector.<IntPoint>();
                        if(_loc13_)
                        {
                        }
                        §§goto(addr448);
                     }
                     §§goto(addr504);
                  }
                  §§push(0);
                  if(_loc13_)
                  {
                     _loc6_ = §§pop();
                     if(!_loc14_)
                     {
                        §§goto(addr365);
                     }
                     §§goto(addr400);
                  }
                  §§goto(addr358);
               }
            }
            addr83:
            for each(_loc8_ in this._debugFields)
            {
               if(_loc13_)
               {
                  _loc7_++;
               }
            }
            if(_loc13_)
            {
               _loc9_ = new Sprite();
               _loc9_.x = _loc7_ * this.width * 10;
               if(!(_loc14_ && Boolean(param2)))
               {
                  this._debugFields[param3] = _loc9_;
                  if(_loc13_)
                  {
                  }
                  addr250:
                  FlexGlobals.topLevelApplication.stage.addChild(_loc9_);
                  §§goto(addr255);
                  addr173:
               }
               §§push(_loc7_);
               if(!(_loc14_ && Boolean(param2)))
               {
                  var _loc11_:* = §§pop();
                  if(!_loc14_)
                  {
                     §§push(1);
                     if(!_loc14_)
                     {
                        §§push(_loc11_);
                        if(_loc13_ || Boolean(param1))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc14_)
                              {
                                 §§push(0);
                                 if(_loc13_)
                                 {
                                 }
                              }
                              addr224:
                              §§push(1);
                              if(!_loc13_)
                              {
                                 addr231:
                                 if(§§pop() !== _loc11_)
                                 {
                                    §§push(3);
                                 }
                              }
                           }
                           else
                           {
                              §§push(2);
                              if(_loc14_)
                              {
                              }
                           }
                           addr246:
                        }
                        addr216:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc14_ && Boolean(param1)))
                           {
                              §§goto(addr224);
                           }
                        }
                        else
                        {
                           §§push(0);
                           if(_loc13_)
                           {
                              §§goto(addr231);
                           }
                        }
                        §§goto(addr246);
                     }
                     §§push(_loc11_);
                     if(!(_loc14_ && Boolean(this)))
                     {
                        §§goto(addr216);
                     }
                     §§goto(addr231);
                  }
                  §§push(2);
                  if(_loc13_ || Boolean(param1))
                  {
                     §§goto(addr216);
                  }
                  §§goto(addr246);
               }
               switch(§§pop())
               {
                  case 0:
                     TweenMax.to(_loc9_,0.1,{"tint":16711680});
                     if(!(_loc14_ && Boolean(param2)))
                     {
                        §§goto(addr250);
                     }
                     break;
                  case 1:
                     TweenMax.to(_loc9_,0.1,{"tint":65280});
                     if(!_loc13_)
                     {
                        §§goto(addr173);
                     }
                     §§goto(addr250);
                  case 2:
                     TweenMax.to(_loc9_,0.1,{"tint":255});
                     if(_loc13_ || Boolean(param1))
                     {
                     }
                     §§goto(addr250);
                  default:
                     §§goto(addr250);
               }
               §§goto(addr255);
            }
            §§goto(addr365);
         }
         if(!this._debugFields[param3])
         {
            if(!_loc14_)
            {
               §§push(0);
               if(_loc13_ || Boolean(this))
               {
                  _loc7_ = §§pop();
               }
               §§goto(addr83);
            }
            §§goto(addr82);
         }
         §§goto(addr255);
      }
      
      public function setUnuseable(param1:int, param2:int, param3:String) : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc4_:IntPoint = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:Sprite = null;
         var _loc9_:Sprite = null;
         var _loc10_:String = null;
         if(!_loc14_)
         {
            if(this.isOutOfBounds(param1,param2))
            {
            }
            §§goto(addr503);
         }
         _loc4_ = new IntPoint(param1,param2);
         if(_loc13_ || Boolean(param3))
         {
            §§push(-1);
            if(_loc13_)
            {
               _loc5_ = §§pop();
               if(_loc13_)
               {
                  if(param3)
                  {
                     if(_loc14_)
                     {
                     }
                     addr90:
                     §§push(0);
                     if(_loc13_)
                     {
                        _loc7_ = §§pop();
                     }
                  }
                  addr78:
                  if(this._debugFields)
                  {
                     if(_loc13_)
                     {
                        addr83:
                        if(!this._debugFields[param3])
                        {
                           if(_loc14_)
                           {
                           }
                        }
                     }
                     §§goto(addr90);
                  }
                  addr249:
                  if(!this._usableTiles[Terrain.TYPE_ALL_TERRAINS])
                  {
                     if(!(_loc14_ && Boolean(param3)))
                     {
                        this._usableTiles[Terrain.TYPE_ALL_TERRAINS] = new Vector.<IntPoint>();
                        if(_loc14_)
                        {
                        }
                        addr392:
                        addr393:
                        if(_loc5_ != -1)
                        {
                           if(!_loc14_)
                           {
                              addr397:
                              this._usableTiles[param3].splice(_loc5_,1);
                              if(!(_loc14_ && Boolean(param2)))
                              {
                                 addr412:
                                 if(param3 != Terrain.TYPE_ALL_TERRAINS)
                                 {
                                    if(!(_loc14_ && Boolean(param3)))
                                    {
                                       addr422:
                                       this._usableTiles[Terrain.TYPE_ALL_TERRAINS].splice(_loc5_,1);
                                       if(_loc13_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr447);
                        }
                        AStarTile(this.map[param1][param2]).removeType(param3);
                        if(_loc14_)
                        {
                        }
                        §§goto(addr447);
                     }
                     if(this._debugFields)
                     {
                        addr447:
                        _loc9_ = this._debugFields[param3];
                        if(_loc9_)
                        {
                           if(!_loc14_)
                           {
                              §§push("cell");
                              if(_loc13_ || Boolean(param3))
                              {
                                 §§push(param1);
                                 if(!_loc14_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc14_ && Boolean(param3)))
                                    {
                                       §§push(§§pop() + "_");
                                       if(_loc13_ || Boolean(param1))
                                       {
                                       }
                                    }
                                    addr494:
                                    _loc10_ = §§pop();
                                    if(!_loc14_)
                                    {
                                       _loc9_.removeChild(_loc9_.getChildByName(_loc10_));
                                    }
                                 }
                                 addr493:
                                 §§goto(addr494);
                                 §§push(§§pop() + §§pop());
                              }
                              §§goto(addr493);
                              §§push(param2);
                           }
                        }
                        §§goto(addr503);
                     }
                     addr503:
                     return;
                  }
                  §§push(0);
                  if(!(_loc14_ && Boolean(param2)))
                  {
                     _loc6_ = §§pop();
                     if(!_loc14_)
                     {
                        loop0:
                        while(true)
                        {
                           §§push(_loc6_);
                           if(!(_loc14_ && Boolean(param3)))
                           {
                              while(true)
                              {
                                 if(§§pop() >= this._usableTiles[param3].length)
                                 {
                                    if(!_loc14_)
                                    {
                                       addr381:
                                       §§push(param3);
                                       if(_loc13_ || Boolean(param1))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc13_)
                                             {
                                                §§goto(addr392);
                                             }
                                          }
                                       }
                                       §§goto(addr412);
                                    }
                                    §§goto(addr392);
                                 }
                                 else
                                 {
                                    §§push(_loc4_.x);
                                    if(_loc14_ && Boolean(param3))
                                    {
                                       continue;
                                    }
                                    §§push(§§pop() == this._usableTiles[param3][_loc6_].x);
                                    if(_loc13_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc13_ || Boolean(this))
                                          {
                                             §§pop();
                                             if(!(_loc14_ && Boolean(param3)))
                                             {
                                                §§push(_loc4_.y);
                                                if(_loc13_)
                                                {
                                                   §§push(§§pop() == this._usableTiles[param3][_loc6_].y);
                                                }
                                                break loop0;
                                             }
                                          }
                                       }
                                    }
                                    if(!§§pop())
                                    {
                                       _loc6_++;
                                       if(_loc14_)
                                       {
                                          break;
                                       }
                                       continue loop0;
                                    }
                                    if(!(_loc14_ && Boolean(this)))
                                    {
                                       §§push(_loc6_);
                                       if(_loc13_)
                                       {
                                          §§push(§§pop());
                                          if(_loc14_ && Boolean(param3))
                                          {
                                             continue;
                                          }
                                       }
                                       _loc5_ = §§pop();
                                       if(_loc13_ || Boolean(param3))
                                       {
                                          §§goto(addr381);
                                       }
                                       §§goto(addr392);
                                    }
                                    §§goto(addr397);
                                 }
                              }
                              §§goto(addr412);
                           }
                           break;
                        }
                     }
                     §§goto(addr422);
                  }
                  §§goto(addr393);
               }
               §§push(0);
            }
            for each(_loc8_ in this._debugFields)
            {
               if(_loc13_ || Boolean(param2))
               {
                  _loc7_++;
               }
            }
            if(!_loc14_)
            {
               _loc9_ = new Sprite();
               _loc9_.x = _loc7_ * this.width * 10;
               if(_loc13_)
               {
                  this._debugFields[param3] = _loc9_;
                  if(!(_loc14_ && Boolean(this)))
                  {
                     §§push(_loc7_);
                     if(!(_loc14_ && Boolean(param3)))
                     {
                        var _loc11_:* = §§pop();
                        if(_loc13_)
                        {
                           §§push(1);
                           if(!(_loc14_ && Boolean(this)))
                           {
                              §§push(_loc11_);
                              if(!_loc14_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc13_)
                                    {
                                       §§push(0);
                                       if(!_loc13_)
                                       {
                                          addr218:
                                          §§push(_loc11_);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(2);
                                    if(!_loc14_)
                                    {
                                       §§goto(addr218);
                                    }
                                 }
                                 addr228:
                              }
                              if(§§pop() !== §§pop())
                              {
                                 §§push(2);
                              }
                              §§goto(addr228);
                           }
                           addr223:
                           §§goto(addr228);
                        }
                        §§push(1);
                        if(!_loc14_)
                        {
                           §§goto(addr223);
                        }
                        §§goto(addr228);
                     }
                     switch(§§pop())
                     {
                        case 0:
                           TweenMax.to(_loc9_,0.1,{"tint":16711680});
                           if(_loc13_)
                           {
                           }
                           FlexGlobals.topLevelApplication.stage.addChild(_loc9_);
                           addr237:
                           break;
                        case 1:
                           TweenMax.to(_loc9_,0.1,{"tint":65280});
                           if(_loc13_ || Boolean(param1))
                           {
                           }
                           §§goto(addr237);
                        default:
                           TweenMax.to(_loc9_,0.1,{"tint":255});
                           if(_loc13_)
                           {
                              §§goto(addr237);
                           }
                     }
                  }
               }
               §§goto(addr249);
            }
            §§goto(addr381);
         }
         if(!this._usableTiles[param3])
         {
            if(!_loc14_)
            {
               this._usableTiles[param3] = new Vector.<IntPoint>();
               if(_loc14_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr83);
         }
         §§goto(addr78);
      }
      
      public function isUseable(param1:int, param2:int, param3:String) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(this.isOutOfBounds(param1,param2));
            if(!(_loc4_ && Boolean(param3)))
            {
               if(!§§pop())
               {
                  if(_loc5_)
                  {
                     §§push(AStarTile(this.map[param1][param2]).getUsable(param3));
                     if(_loc5_)
                     {
                        return §§pop();
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         addr63:
         false;
         return §§pop();
      }
      
      public function isOutOfBounds(param1:int, param2:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            §§push(param1);
            if(!(_loc3_ && Boolean(param2)))
            {
               §§push(0);
               if(!_loc3_)
               {
                  §§push(§§pop() < §§pop());
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(!_loc3_)
                     {
                        if(!§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§pop();
                              addr126:
                              if(!_loc3_)
                              {
                                 §§push(param1);
                                 if(_loc4_)
                                 {
                                 }
                                 addr117:
                                 §§push(this.height);
                              }
                              §§push(true);
                              if(!(_loc3_ && _loc3_))
                              {
                                 return §§pop();
                              }
                              §§goto(addr136);
                           }
                           addr123:
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§goto(addr126);
                              }
                              §§goto(addr136);
                           }
                        }
                        addr79:
                        §§push(§§pop());
                        if(_loc4_)
                        {
                        }
                        addr103:
                        if(!§§pop())
                        {
                           if(_loc4_)
                           {
                              §§pop();
                              if(_loc4_)
                              {
                                 §§goto(addr117);
                                 §§push(param2);
                              }
                              §§goto(addr126);
                           }
                        }
                        §§goto(addr123);
                     }
                     if(!§§pop())
                     {
                        if(_loc4_ || Boolean(param2))
                        {
                        }
                        §§goto(addr123);
                     }
                     addr102:
                     §§goto(addr103);
                     §§push(§§pop());
                  }
                  §§pop();
                  if(_loc4_)
                  {
                     §§push(param2);
                     if(_loc4_)
                     {
                        §§push(0);
                        if(!_loc3_)
                        {
                           addr99:
                           §§push(§§pop() < §§pop());
                           if(!_loc3_)
                           {
                              §§goto(addr102);
                           }
                           §§goto(addr123);
                        }
                     }
                     §§goto(addr117);
                  }
               }
               §§goto(addr120);
            }
            §§push(this.width);
            if(!(_loc3_ && Boolean(param2)))
            {
               §§push(§§pop() - 1);
               if(_loc4_ || Boolean(param2))
               {
                  §§push(§§pop() > §§pop());
                  if(!_loc3_)
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr123);
               }
               addr120:
               §§push(§§pop() > §§pop() - 1);
               if(_loc4_)
               {
                  §§goto(addr123);
               }
               §§goto(addr136);
            }
            §§goto(addr99);
         }
         addr136:
         false;
         return §§pop();
      }
      
      public function get usableTiles() : Dictionary
      {
         return this._usableTiles;
      }
      
      public function setAllTilesUnusable() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:Sprite = null;
         var _loc3_:Vector.<IntPoint> = null;
         var _loc4_:* = 0;
         for each(_loc1_ in this._debugFields)
         {
            if(_loc8_)
            {
               RandomUtilities.cleanRemoveChild(_loc1_);
            }
         }
         if(!(_loc7_ && Boolean(this)))
         {
            if(this._debugTerrains)
            {
               if(_loc8_ || _loc2_)
               {
               }
            }
            addr65:
            var _loc2_:int = 0;
            if(!_loc7_)
            {
               loop1:
               while(true)
               {
                  §§push(_loc2_);
                  if(_loc8_)
                  {
                     loop2:
                     while(true)
                     {
                        §§push(this.width);
                        addr159:
                        while(true)
                        {
                           if(§§pop() >= §§pop())
                           {
                              if(!(_loc7_ && Boolean(_loc3_)))
                              {
                                 break;
                              }
                              §§goto(addr215);
                           }
                           §§push(0);
                           if(_loc8_)
                           {
                              _loc4_ = §§pop();
                              if(_loc8_ || Boolean(_loc3_))
                              {
                              }
                              do
                              {
                                 _loc4_++;
                              }
                              while(!(_loc7_ && Boolean(_loc2_)));
                              
                              continue loop1;
                              addr118:
                           }
                           continue loop2;
                        }
                        addr167:
                        break loop1;
                     }
                     addr157:
                  }
                  break;
               }
               var _loc5_:* = §§pop();
               if(!_loc7_)
               {
                  for each(_loc3_ in this._usableTiles)
                  {
                     if(_loc8_ || Boolean(this))
                     {
                        while(_loc3_.length > 0)
                        {
                           _loc3_.pop();
                           if(_loc7_ && Boolean(_loc1_))
                           {
                              break;
                           }
                        }
                     }
                  }
               }
               addr215:
               return;
               addr154:
            }
            while(true)
            {
               §§push(_loc4_);
               if(!(_loc7_ && Boolean(this)))
               {
                  §§push(this.height);
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(!_loc7_)
                        {
                           addr146:
                           _loc2_++;
                           if(_loc7_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr167);
                        }
                        §§goto(addr154);
                     }
                     else if(this.map[_loc2_][_loc4_] is AStarTile)
                     {
                        if(!_loc7_)
                        {
                           AStarTile(this.map[_loc2_][_loc4_]).cleanTile();
                           if(!(_loc8_ || Boolean(_loc3_)))
                           {
                              §§goto(addr146);
                           }
                        }
                        §§goto(addr167);
                     }
                     §§goto(addr118);
                  }
                  §§goto(addr159);
               }
               §§goto(addr157);
            }
         }
         this._debugFields = new Dictionary();
         §§goto(addr65);
      }
   }
}

