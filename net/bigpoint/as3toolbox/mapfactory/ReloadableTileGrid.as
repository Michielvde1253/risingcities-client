package net.bigpoint.as3toolbox.mapfactory
{
   import flash.display.BitmapData;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class ReloadableTileGrid extends EventDispatcher implements ITileGrid
   {
      private var _requestedReloadableTiles:Array;
      
      private var _timestampedTiles:Vector.<Tile>;
      
      private var _now:int;
      
      private var _placeHolder:BitmapData;
      
      protected var _removeDelayInSec:int;
      
      private var _reloadedTileRemover:Timer;
      
      private var _config:IConfig;
      
      private var _tiledMap:TileMap;
      
      public function ReloadableTileGrid(param1:BitmapData = null, param2:int = 5)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            this._requestedReloadableTiles = [];
            if(!_loc3_)
            {
               super();
               if(_loc3_)
               {
               }
            }
            this._placeHolder = param1;
            if(!(_loc3_ && Boolean(param2)))
            {
               this._removeDelayInSec = param2;
            }
         }
      }
      
      public function build() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._timestampedTiles = new Vector.<Tile>();
            if(!(_loc1_ && _loc2_))
            {
               if(this._placeHolder != null)
               {
                  if(_loc1_)
                  {
                  }
                  §§goto(addr160);
               }
               else
               {
                  this._placeHolder = new BitmapData(this._config.tileWidth,this._config.tileHeight,true,0);
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr137);
                  }
               }
            }
            if(this._placeHolder.width != this._config.tileWidth)
            {
               if(_loc2_ || _loc1_)
               {
                  throw new Error("placeHolder width is " + this._placeHolder.width + ", but must be " + this._config.tileWidth);
               }
            }
            else if(this._placeHolder.height != this._config.tileHeight)
            {
               if(!(_loc1_ && _loc2_))
               {
                  throw new Error("placeHolder height is " + this._placeHolder.height + ", but must be " + this._config.tileHeight);
               }
            }
            addr137:
            if(this._removeDelayInSec * 1000 != -1000)
            {
               if(!_loc1_)
               {
                  this._reloadedTileRemover = new Timer(1000,0);
                  if(!_loc1_)
                  {
                     §§goto(addr160);
                  }
               }
            }
            §§goto(addr160);
         }
         this._reloadedTileRemover.start();
         addr160:
         this._reloadedTileRemover.addEventListener(TimerEvent.TIMER,this.handleReloadedTileRemover);
         if(_loc1_ && Boolean(this))
         {
         }
      }
      
      public function getBitmapData(param1:Tile) : BitmapData
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:BitmapData = null;
         var _loc3_:ReloadableTile = null;
         if(!_loc5_)
         {
            if(param1 is ReloadableTile)
            {
            }
            addr241:
            return null;
            addr240:
         }
         §§push(null);
         if(_loc4_)
         {
            _loc2_ = §§pop();
            _loc3_ = ReloadableTile(param1);
            if(!_loc5_)
            {
               if(_loc3_.cacheID != null)
               {
                  if(_loc4_)
                  {
                  }
               }
               else
               {
                  if(_loc3_.bitmapData != null)
                  {
                     _loc2_ = _loc3_.bitmapData;
                  }
                  addr208:
                  if(_loc3_.timestamp == -1)
                  {
                     if(!_loc5_)
                     {
                        addr221:
                        this._timestampedTiles.push(_loc3_);
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                     §§goto(addr240);
                  }
                  _loc3_.timestamp = this._now;
                  if(_loc4_)
                  {
                     §§goto(addr238);
                  }
                  else
                  {
                     §§goto(addr240);
                  }
               }
               addr139:
               _loc2_ = this._placeHolder;
               if(!_loc5_)
               {
                  §§push(_loc3_.loading);
                  if(_loc4_)
                  {
                     §§push(!§§pop());
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(_loc2_))
                           {
                           }
                        }
                        addr189:
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(param1))
                           {
                              addr201:
                              this._requestedReloadableTiles[_loc3_.fileKey] = param1;
                              addr197:
                           }
                        }
                        §§goto(addr208);
                     }
                  }
                  §§pop();
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  §§goto(addr197);
               }
               §§push(this._requestedReloadableTiles);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§push(_loc3_.fileKey);
                  if(!_loc5_)
                  {
                     §§goto(addr189);
                     §§push(!§§pop()[§§pop()]);
                  }
               }
               §§goto(addr201);
            }
            §§push(SimpleTile.bitmapDataCache);
            if(_loc4_ || Boolean(_loc3_))
            {
               if(!§§pop()[_loc3_.cacheID])
               {
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     _loc2_ = this._placeHolder;
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(_loc3_.loading);
                        if(_loc4_)
                        {
                           §§push(!§§pop());
                           if(_loc4_)
                           {
                           }
                           addr108:
                           if(§§pop())
                           {
                              if(_loc5_)
                              {
                              }
                              §§goto(addr240);
                           }
                           addr126:
                        }
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§pop();
                              if(_loc4_)
                              {
                                 §§push(this._requestedReloadableTiles);
                                 if(!(_loc5_ && Boolean(param1)))
                                 {
                                    addr122:
                                    §§push(_loc3_.fileKey);
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       §§push(!§§pop()[§§pop()]);
                                    }
                                    §§pop()[§§pop()] = param1;
                                    if(!_loc5_)
                                    {
                                       §§goto(addr126);
                                    }
                                    §§goto(addr221);
                                 }
                                 addr120:
                                 §§goto(addr122);
                                 §§push(_loc3_.fileKey);
                              }
                              addr238:
                              return _loc2_;
                           }
                        }
                        §§goto(addr108);
                     }
                     §§goto(addr120);
                     §§push(this._requestedReloadableTiles);
                  }
                  else
                  {
                     §§goto(addr139);
                  }
                  §§goto(addr208);
               }
               else
               {
                  §§push(SimpleTile.bitmapDataCache);
               }
               addr134:
               §§goto(addr208);
            }
            _loc2_ = §§pop()[_loc3_.cacheID];
            §§goto(addr134);
         }
         §§goto(addr241);
      }
      
      final private function handleReloadedTileRemover(param1:TimerEvent) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:ReloadableTile = null;
         var _loc2_:int = getTimer();
         var _loc3_:* = 0;
         while(_loc3_ < this._timestampedTiles.length)
         {
            _loc4_ = this._timestampedTiles[_loc3_] as ReloadableTile;
            if(_loc5_ || Boolean(this))
            {
               §§push(_loc2_);
               if(_loc5_)
               {
                  if(§§pop() - _loc4_.timestamp > this._removeDelayInSec * 1000)
                  {
                     if(_loc6_ && Boolean(param1))
                     {
                        continue;
                     }
                     _loc4_.removeBitmapData();
                     if(_loc6_ && Boolean(_loc2_))
                     {
                     }
                     addr97:
                     §§push(_loc3_);
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§push(§§pop() - 1);
                     }
                  }
                  addr109:
                  _loc3_++;
                  continue;
               }
               _loc3_ = §§pop();
               if(_loc6_)
               {
                  continue;
               }
               §§goto(addr109);
            }
            _loc4_.timestamp = -1;
            if(!(_loc5_ || Boolean(_loc2_)))
            {
               continue;
            }
            this._timestampedTiles.splice(_loc3_,1);
            if(!_loc5_)
            {
               continue;
            }
            §§goto(addr97);
         }
      }
      
      public function cleanup(param1:Boolean) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:Tile = null;
         var _loc3_:ReloadableTile = null;
         for each(_loc2_ in this._config.tiles)
         {
            if(_loc6_ || Boolean(_loc3_))
            {
               if(!(_loc2_ is ReloadableTile))
               {
                  continue;
               }
            }
            _loc3_ = _loc2_ as ReloadableTile;
            if(_loc6_ || Boolean(_loc2_))
            {
               if(_loc3_.bitmapData != null)
               {
                  if(_loc6_ || param1)
                  {
                     if(param1)
                     {
                        if(_loc6_ || param1)
                        {
                           _loc3_.bitmapData.dispose();
                           if(!_loc6_)
                           {
                              continue;
                           }
                        }
                     }
                  }
                  _loc3_.bitmapData = null;
                  if(_loc7_ && param1)
                  {
                     continue;
                  }
               }
            }
            _loc3_.cacheID = null;
            if(_loc6_ || Boolean(this))
            {
               _loc3_.fileKey = null;
            }
         }
         if(_loc6_ || param1)
         {
            if(this._reloadedTileRemover != null)
            {
               if(_loc6_ || Boolean(this))
               {
                  this._reloadedTileRemover.stop();
                  if(_loc6_)
                  {
                     this._reloadedTileRemover.removeEventListener(TimerEvent.TIMER,this.handleReloadedTileRemover);
                     if(_loc6_ || param1)
                     {
                        this._reloadedTileRemover = null;
                        if(_loc6_ || Boolean(this))
                        {
                        }
                        addr200:
                        this._placeHolder = null;
                        §§goto(addr203);
                     }
                  }
               }
               this._requestedReloadableTiles = null;
               addr172:
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§goto(addr189);
               }
               this._placeHolder.dispose();
               if(_loc7_)
               {
               }
               §§goto(addr200);
            }
         }
         this._timestampedTiles = null;
         if(_loc6_ || Boolean(_loc2_))
         {
            §§goto(addr172);
         }
         addr189:
         if(this._placeHolder != null)
         {
            if(_loc7_)
            {
            }
         }
         addr203:
      }
      
      final public function updateReloadableTile(param1:String, param2:BitmapData) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ReloadableTile = this._requestedReloadableTiles[param1];
         if(_loc5_ || Boolean(param2))
         {
            delete this._requestedReloadableTiles[param1];
            if(_loc5_)
            {
            }
            §§goto(addr66);
         }
         _loc3_.updateBitmapData(param2);
         if(!_loc4_)
         {
            _loc3_.loading = false;
            if(!(_loc4_ && Boolean(param1)))
            {
               this._tiledMap.copyTiles();
            }
         }
         addr66:
      }
      
      public function executePreJobs() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._now = getTimer();
         }
      }
      
      public function executePostJobs() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ReloadableTile = null;
         for each(_loc1_ in this._requestedReloadableTiles)
         {
            if(_loc4_)
            {
               this.loadRequestedTile(_loc1_);
            }
         }
      }
      
      final private function loadRequestedTile(param1:ReloadableTile) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:TileMapEvent = null;
         if(_loc3_)
         {
            if(!param1.loading)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               _loc2_ = new TileMapEvent(TileMapEvent.LOAD_REQUEST);
               addr38:
               if(_loc3_)
               {
                  _loc2_.fileKey = param1.fileKey;
                  if(_loc3_)
                  {
                  }
                  addr66:
                  dispatchEvent(_loc2_);
               }
               _loc2_.tiledMapID = this._tiledMap.id;
               if(_loc3_)
               {
                  §§goto(addr66);
               }
            }
            return;
         }
         param1.loading = true;
         §§goto(addr38);
      }
      
      public function set tiledMap(param1:TileMap) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._tiledMap = param1;
         }
      }
      
      public function set config(param1:IConfig) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._config = param1;
         }
      }
   }
}

