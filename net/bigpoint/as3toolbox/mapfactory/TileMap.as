package net.bigpoint.as3toolbox.mapfactory
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class TileMap extends Sprite
   {
      private var tileRect:Rectangle;
      
      private var max_tiles_x:int;
      
      private var max_tiles_y:int;
      
      private var maxFitTilesX:int;
      
      private var maxFitTilesY:int;
      
      private var backbuffer:BitmapData;
      
      private var canvas:Sprite;
      
      private var canvasRect:Rectangle;
      
      private var dX:int;
      
      private var dY:int;
      
      private var point:Point;
      
      private var lastPX:int = -2147483648;
      
      private var lastPY:int = -2147483648;
      
      private var pX:int;
      
      private var pY:int;
      
      private var backbufferWidth:int;
      
      private var backbufferHeight:int;
      
      private var oldXOffset:int = -2147483648;
      
      private var oldYOffset:int = -2147483648;
      
      private var _id:int;
      
      private var offsetPoint:Point;
      
      private var xOffset:int;
      
      private var yOffset:int;
      
      protected var _config:IConfig;
      
      private var _grids:Vector.<ITileGrid>;
      
      private var _overlays:Vector.<IOverlay>;
      
      public function TileMap(param1:IConfig, param2:Vector.<ITileGrid>, param3:Vector.<IOverlay>)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param1))
         {
            this.point = new Point();
            if(!_loc4_)
            {
               this.offsetPoint = new Point();
               if(!_loc4_)
               {
                  this._grids = new Vector.<ITileGrid>();
                  if(_loc5_)
                  {
                     super();
                     if(_loc5_)
                     {
                     }
                     §§goto(addr69);
                  }
               }
            }
         }
         this._config = param1;
         if(_loc5_)
         {
            this._grids = param2;
            if(_loc5_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         this._overlays = param3;
         if(!(_loc4_ && Boolean(this)))
         {
            this.init();
         }
      }
      
      public static function createMap(param1:int, param2:int, param3:Boolean = false, param4:Boolean = true) : Vector.<Vector.<IMapElement>>
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc7_:* = 0;
         var _loc8_:MapElement = null;
         var _loc5_:Vector.<Vector.<IMapElement>> = new Vector.<Vector.<IMapElement>>(param2,param3);
         var _loc6_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc6_);
            loop1:
            while(true)
            {
               §§push(param2);
               loop2:
               while(true)
               {
                  if(§§pop() < §§pop())
                  {
                     _loc5_[_loc6_] = new Vector.<IMapElement>(param1,param3);
                     if(!_loc9_)
                     {
                        break;
                     }
                     §§push(0);
                     if(_loc9_)
                     {
                        _loc7_ = §§pop();
                        if(!(_loc10_ && param3))
                        {
                           addr121:
                           do
                           {
                              §§push(_loc7_);
                           }
                           while(_loc9_);
                           
                           continue loop1;
                           addr121:
                        }
                        while(true)
                        {
                           _loc7_++;
                           §§goto(addr121);
                        }
                        addr120:
                     }
                     while(true)
                     {
                        §§push(param1);
                        if(!(_loc9_ || Boolean(param1)))
                        {
                           continue loop2;
                        }
                        if(§§pop() >= §§pop())
                        {
                           if(_loc9_)
                           {
                              _loc6_++;
                              if(!_loc10_)
                              {
                                 break loop2;
                              }
                           }
                           break;
                        }
                        if(param4)
                        {
                           if(!(_loc9_ || param3))
                           {
                              break;
                           }
                           _loc8_ = new MapElement();
                           _loc8_.setTileID(-1);
                           if(_loc9_ || Boolean(param1))
                           {
                              _loc5_[_loc6_][_loc7_] = _loc8_;
                              if(_loc10_ && param3)
                              {
                              }
                           }
                           §§goto(addr121);
                        }
                        else
                        {
                           _loc5_[_loc6_][_loc7_] = null;
                           if(!(_loc9_ || Boolean(param2)))
                           {
                              break;
                           }
                        }
                        §§goto(addr120);
                     }
                  }
                  return _loc5_;
               }
               continue loop0;
            }
         }
      }
      
      final private function normalizeTiles(param1:Vector.<Tile>) : Vector.<Tile>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc5_:Tile = null;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         while(_loc3_ < param1.length)
         {
            _loc5_ = param1[_loc3_];
            §§push(_loc5_ == null);
            if(!_loc6_)
            {
               §§push(!§§pop());
               if(_loc7_ || Boolean(this))
               {
               }
               addr50:
               §§pop();
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push(_loc5_.id);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     addr69:
                     if(§§pop() > _loc2_)
                     {
                        if(_loc7_)
                        {
                        }
                     }
                     addr97:
                     _loc3_++;
                     continue;
                  }
                  addr89:
                  _loc2_ = §§pop();
                  if(_loc6_ && Boolean(_loc2_))
                  {
                     continue;
                  }
                  §§goto(addr97);
               }
               §§push(_loc5_.id);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(§§pop());
               }
               §§goto(addr89);
            }
            if(§§pop())
            {
               if(_loc7_ || Boolean(this))
               {
                  §§goto(addr50);
               }
            }
            §§goto(addr69);
         }
         var _loc4_:Vector.<Tile> = new Vector.<Tile>(_loc2_ + 1,false);
         if(_loc7_)
         {
            §§push(0);
            if(_loc7_)
            {
               _loc3_ = §§pop();
               if(_loc7_ || Boolean(param1))
               {
               }
               §§goto(addr161);
            }
            loop1:
            while(§§pop() < param1.length)
            {
               _loc5_ = param1[_loc3_];
               if(_loc5_ != null)
               {
                  addr157:
                  if(_loc7_)
                  {
                     _loc4_[_loc5_.id] = _loc5_;
                     if(_loc7_ || Boolean(param1))
                     {
                     }
                  }
                  while(true)
                  {
                     continue loop1;
                  }
                  addr157:
               }
               _loc3_++;
               §§goto(addr157);
            }
            addr161:
            param1 = null;
            return _loc4_;
         }
         §§goto(addr157);
      }
      
      final private function init() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IOverlay = null;
         if(!(_loc4_ && Boolean(this)))
         {
            this._config.tiles = this.normalizeTiles(this._config.tiles);
         }
         var _loc2_:int = 0;
         for each(_loc1_ in this._overlays)
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               _loc1_.build();
            }
         }
         if(_loc5_)
         {
            this.tileRect = new Rectangle();
            if(_loc5_)
            {
               this.tileRect.width = this._config.tileWidth;
               if(_loc5_ || Boolean(this))
               {
                  this.tileRect.height = this._config.tileHeight;
                  if(!_loc4_)
                  {
                     this.canvas = new Sprite();
                     if(!_loc4_)
                     {
                        this.canvas.mouseEnabled = false;
                        if(_loc5_ || Boolean(_loc2_))
                        {
                        }
                        this.max_tiles_y = this._config.map.length;
                        addr121:
                        if(_loc5_)
                        {
                        }
                        addr146:
                        this.addEventListener(Event.ADDED_TO_STAGE,this.handleAddedToStageEvent);
                     }
                     this.canvas.mouseChildren = false;
                     if(_loc5_)
                     {
                     }
                     §§goto(addr146);
                  }
               }
               this.createCanvas();
               if(_loc5_)
               {
               }
               §§goto(addr121);
            }
            §§goto(addr152);
         }
         this.max_tiles_x = this._config.map[0].length;
         if(!_loc4_)
         {
            §§goto(addr121);
         }
         addr152:
      }
      
      final private function handleAddedToStageEvent(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.removeEventListener(Event.ADDED_TO_STAGE,this.handleAddedToStageEvent);
            §§goto(addr113);
         }
         addr113:
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._config);
            if(_loc3_ || Boolean(param1))
            {
               §§push(§§pop().xOffset);
               if(_loc3_)
               {
                  §§push(0);
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§push(§§pop() == §§pop());
                     if(!_loc2_)
                     {
                        §§push(!§§pop());
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        addr81:
                        if(!§§pop())
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                              this.setPosition(this.xOffset,this.yOffset);
                              if(_loc2_ && _loc3_)
                              {
                              }
                           }
                        }
                        else
                        {
                           this.copyTiles();
                        }
                     }
                     if(!§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(this._config);
                           }
                        }
                     }
                     §§goto(addr81);
                  }
                  addr78:
                  §§push(§§pop() == §§pop());
                  if(_loc2_)
                  {
                  }
                  §§goto(addr81);
               }
               addr77:
               §§goto(addr78);
               §§push(0);
            }
            §§goto(addr77);
            §§push(§§pop().yOffset);
         }
      }
      
      final private function createCanvas() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.maxFitTilesX = Math.ceil(this._config.viewportWidth / this._config.tileWidth) + 2;
            if(!_loc2_)
            {
               this.maxFitTilesY = Math.ceil(this._config.viewportHeight / this._config.tileHeight) + 2;
               if(!(_loc2_ && Boolean(this)))
               {
                  this.backbuffer = new BitmapData(this._config.viewportWidth + this._config.tileWidth * 2,this._config.viewportHeight + this._config.tileHeight * 2,true,0);
                  if(_loc1_)
                  {
                     this.backbufferWidth = this.backbuffer.width;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr161:
               this.addChild(this.canvas);
            }
            §§goto(addr165);
         }
         this.backbufferHeight = this.backbuffer.height;
         if(!(_loc2_ && _loc2_))
         {
            this.canvas.x = -this._config.tileWidth;
            if(_loc2_)
            {
            }
            §§goto(addr161);
         }
         this.canvas.y = -this._config.tileHeight;
         if(!(_loc2_ && _loc1_))
         {
            this.canvasRect = this.backbuffer.rect;
            if(!_loc2_)
            {
               if(!this.contains(this.canvas))
               {
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
            }
            addr165:
            return;
         }
         §§goto(addr161);
      }
      
      final internal function copyTiles() : void
      {
         var _loc19_:Boolean = true;
         var _loc20_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:IOverlay = null;
         var _loc9_:IMapElement = null;
         var _loc10_:Vector.<int> = null;
         var _loc11_:* = 0;
         var _loc12_:Tile = null;
         var _loc13_:BitmapData = null;
         var _loc14_:ITileGrid = null;
         if(!_loc20_)
         {
            if(this.parent == null)
            {
               if(_loc19_ || Boolean(_loc1_))
               {
               }
            }
            var _loc15_:* = 0;
            var _loc16_:* = this._grids;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc16_,_loc15_));
               if(_loc19_ || Boolean(_loc2_))
               {
                  if(§§pop())
                  {
                     continue;
                  }
                  if(_loc19_)
                  {
                     if(!(_loc20_ && Boolean(this)))
                     {
                        if(!_loc20_)
                        {
                           §§push(this.pX);
                           if(_loc19_)
                           {
                              §§push(this.maxFitTilesX);
                              if(!(_loc20_ && Boolean(this)))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!_loc20_)
                                 {
                                    §§push(§§pop() - 1);
                                    if(_loc19_)
                                    {
                                       §§push(§§pop());
                                       if(!_loc20_)
                                       {
                                          _loc1_ = §§pop();
                                          if(!_loc20_)
                                          {
                                             §§push(this.pY);
                                             if(_loc19_ || Boolean(_loc2_))
                                             {
                                             }
                                             addr201:
                                             _loc5_ = §§pop();
                                             if(!_loc20_)
                                             {
                                                addr204:
                                                loop1:
                                                while(true)
                                                {
                                                   §§push(_loc5_);
                                                   if(!_loc20_)
                                                   {
                                                      loop2:
                                                      while(true)
                                                      {
                                                         §§push(_loc2_);
                                                         addr689:
                                                         loop3:
                                                         while(true)
                                                         {
                                                            §§push(this.dY);
                                                            loop4:
                                                            while(true)
                                                            {
                                                               §§push(§§pop() - §§pop());
                                                               loop5:
                                                               while(true)
                                                               {
                                                                  if(§§pop() >= §§pop())
                                                                  {
                                                                     if(_loc19_)
                                                                     {
                                                                        addr695:
                                                                        §§push(0);
                                                                        if(_loc19_ || Boolean(_loc3_))
                                                                        {
                                                                        }
                                                                        addr794:
                                                                        _loc15_ = §§pop();
                                                                        if(_loc19_ || Boolean(this))
                                                                        {
                                                                           addr809:
                                                                           _loc16_ = this._grids;
                                                                           while(true)
                                                                           {
                                                                              §§push(§§hasnext(_loc16_,_loc15_));
                                                                              break loop0;
                                                                           }
                                                                        }
                                                                        return;
                                                                        addr825:
                                                                     }
                                                                     addr793:
                                                                     §§goto(addr794);
                                                                     §§push(0);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(0);
                                                                     if(!_loc19_)
                                                                     {
                                                                        continue loop2;
                                                                     }
                                                                     _loc6_ = §§pop();
                                                                     if(!_loc20_)
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           §§push(this.pX);
                                                                           if(_loc19_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(!_loc20_)
                                                                              {
                                                                                 _loc7_ = §§pop();
                                                                                 if(_loc19_)
                                                                                 {
                                                                                    addr648:
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(_loc7_);
                                                                                       if(!(_loc19_ || Boolean(_loc1_)))
                                                                                       {
                                                                                          continue loop2;
                                                                                       }
                                                                                       loop7:
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(_loc1_);
                                                                                          if(_loc20_)
                                                                                          {
                                                                                             continue loop3;
                                                                                          }
                                                                                          loop8:
                                                                                          while(true)
                                                                                          {
                                                                                             §§push(this.dX);
                                                                                             if(_loc20_ && Boolean(_loc2_))
                                                                                             {
                                                                                                continue loop4;
                                                                                             }
                                                                                             §§push(§§pop() - §§pop());
                                                                                             if(_loc20_)
                                                                                             {
                                                                                                continue loop5;
                                                                                             }
                                                                                             if(§§pop() >= §§pop())
                                                                                             {
                                                                                                if(!_loc20_)
                                                                                                {
                                                                                                   _loc3_++;
                                                                                                   if(_loc20_)
                                                                                                   {
                                                                                                      continue loop1;
                                                                                                   }
                                                                                                   _loc5_++;
                                                                                                   if(_loc19_ || Boolean(this))
                                                                                                   {
                                                                                                      continue loop1;
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   addr770:
                                                                                                   this.canvas.graphics.drawRect(0,0,this.backbufferWidth,this.backbufferHeight);
                                                                                                   if(_loc20_)
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr793);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§push(_loc7_);
                                                                                                if(!_loc20_)
                                                                                                {
                                                                                                   §§push(0);
                                                                                                   if(!_loc20_)
                                                                                                   {
                                                                                                      §§push(§§pop() >= §§pop());
                                                                                                      if(_loc19_)
                                                                                                      {
                                                                                                         §§push(§§pop());
                                                                                                         if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                         {
                                                                                                            if(§§pop())
                                                                                                            {
                                                                                                               addr330:
                                                                                                               if(!(_loc20_ && Boolean(this)))
                                                                                                               {
                                                                                                                  §§pop();
                                                                                                                  if(!(_loc20_ && Boolean(_loc1_)))
                                                                                                                  {
                                                                                                                     §§push(_loc7_);
                                                                                                                     if(_loc19_ || Boolean(_loc3_))
                                                                                                                     {
                                                                                                                     }
                                                                                                                     addr294:
                                                                                                                     §§push(0);
                                                                                                                     if(_loc20_ && Boolean(_loc1_))
                                                                                                                     {
                                                                                                                        continue loop3;
                                                                                                                     }
                                                                                                                  }
                                                                                                               }
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  if(§§pop())
                                                                                                                  {
                                                                                                                     if(_loc20_ && Boolean(this))
                                                                                                                     {
                                                                                                                     }
                                                                                                                  }
                                                                                                                  else
                                                                                                                  {
                                                                                                                     §§push(-2);
                                                                                                                     if(_loc19_ || Boolean(this))
                                                                                                                     {
                                                                                                                     }
                                                                                                                  }
                                                                                                                  §§goto(addr794);
                                                                                                               }
                                                                                                               addr330:
                                                                                                            }
                                                                                                         }
                                                                                                         while(true)
                                                                                                         {
                                                                                                            if(§§pop())
                                                                                                            {
                                                                                                               if(_loc19_)
                                                                                                               {
                                                                                                                  §§pop();
                                                                                                                  if(_loc19_ || Boolean(this))
                                                                                                                  {
                                                                                                                     §§push(_loc5_);
                                                                                                                     if(_loc20_)
                                                                                                                     {
                                                                                                                        continue loop2;
                                                                                                                     }
                                                                                                                     while(true)
                                                                                                                     {
                                                                                                                        §§push(this.max_tiles_y);
                                                                                                                        if(!_loc19_)
                                                                                                                        {
                                                                                                                           continue loop8;
                                                                                                                        }
                                                                                                                     }
                                                                                                                  }
                                                                                                                  addr759:
                                                                                                                  this.canvas.graphics.beginBitmapFill(this.backbuffer,null,false,false);
                                                                                                                  if(!_loc20_)
                                                                                                                  {
                                                                                                                     §§goto(addr770);
                                                                                                                  }
                                                                                                                  §§goto(addr793);
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr330);
                                                                                                         }
                                                                                                         addr311:
                                                                                                      }
                                                                                                      addr277:
                                                                                                      §§push(§§pop());
                                                                                                      if(_loc19_)
                                                                                                      {
                                                                                                         addr310:
                                                                                                         if(§§pop())
                                                                                                         {
                                                                                                            if(!_loc20_)
                                                                                                            {
                                                                                                               §§pop();
                                                                                                               if(!_loc20_)
                                                                                                               {
                                                                                                                  §§push(_loc5_);
                                                                                                                  if(_loc20_ && Boolean(_loc3_))
                                                                                                                  {
                                                                                                                     continue loop7;
                                                                                                                  }
                                                                                                                  §§goto(addr294);
                                                                                                               }
                                                                                                               §§goto(addr793);
                                                                                                            }
                                                                                                         }
                                                                                                         while(true)
                                                                                                         {
                                                                                                         }
                                                                                                         addr310:
                                                                                                      }
                                                                                                      §§goto(addr311);
                                                                                                   }
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§goto(addr330);
                                                                                                   }
                                                                                                }
                                                                                                §§push(this.max_tiles_x);
                                                                                                if(!_loc20_)
                                                                                                {
                                                                                                   §§push(§§pop() < §§pop());
                                                                                                   if(_loc19_ || Boolean(_loc1_))
                                                                                                   {
                                                                                                      §§goto(addr277);
                                                                                                   }
                                                                                                   §§goto(addr310);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr825);
                                                                                          }
                                                                                          §§goto(addr809);
                                                                                       }
                                                                                    }
                                                                                    addr648:
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    _loc9_ = this._config.map[_loc5_][_loc7_] as IMapElement;
                                                                                    _loc10_ = _loc9_.getTileIDs();
                                                                                    §§push(_loc10_[0]);
                                                                                    if(_loc19_)
                                                                                    {
                                                                                       _loc4_ = §§pop();
                                                                                       if(_loc19_)
                                                                                       {
                                                                                          §§push(0);
                                                                                          if(!_loc20_)
                                                                                          {
                                                                                             _loc15_ = §§pop();
                                                                                             if(_loc19_ || Boolean(_loc2_))
                                                                                             {
                                                                                                _loc16_ = _loc10_;
                                                                                                if(!(_loc20_ && Boolean(_loc1_)))
                                                                                                {
                                                                                                   addr514:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(§§hasnext(_loc16_,_loc15_));
                                                                                                      if(!(_loc20_ && Boolean(_loc1_)))
                                                                                                      {
                                                                                                         if(!§§pop())
                                                                                                         {
                                                                                                            if(_loc19_ || Boolean(_loc3_))
                                                                                                            {
                                                                                                               if(!_loc20_)
                                                                                                               {
                                                                                                                  if(_loc20_ && Boolean(_loc1_))
                                                                                                                  {
                                                                                                                  }
                                                                                                                  while(true)
                                                                                                                  {
                                                                                                                     _loc6_++;
                                                                                                                     if(_loc19_ || Boolean(_loc2_))
                                                                                                                     {
                                                                                                                     }
                                                                                                                     §§goto(addr648);
                                                                                                                  }
                                                                                                                  addr639:
                                                                                                               }
                                                                                                            }
                                                                                                            while(true)
                                                                                                            {
                                                                                                               addr636:
                                                                                                               while(true)
                                                                                                               {
                                                                                                                  if(!_loc20_)
                                                                                                                  {
                                                                                                                     §§goto(addr639);
                                                                                                                  }
                                                                                                                  §§goto(addr648);
                                                                                                               }
                                                                                                            }
                                                                                                            addr635:
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            §§push(§§nextvalue(_loc15_,_loc16_));
                                                                                                            if(_loc19_ || Boolean(_loc2_))
                                                                                                            {
                                                                                                               §§push(§§pop());
                                                                                                               if(!(_loc20_ && Boolean(this)))
                                                                                                               {
                                                                                                                  _loc11_ = §§pop();
                                                                                                               }
                                                                                                               addr413:
                                                                                                               if(§§pop() == §§pop())
                                                                                                               {
                                                                                                                  continue;
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr413);
                                                                                                            §§push(-1);
                                                                                                         }
                                                                                                      }
                                                                                                      break;
                                                                                                   }
                                                                                                   loop14:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      if(!§§pop())
                                                                                                      {
                                                                                                         §§goto(addr635);
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         _loc8_ = §§nextvalue(_loc15_,_loc16_);
                                                                                                         if(_loc19_)
                                                                                                         {
                                                                                                            this.point.x = _loc6_ * this.tileRect.width + this.tileRect.width;
                                                                                                            if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                            {
                                                                                                               this.point.y = _loc3_ * this.tileRect.height + this.tileRect.height;
                                                                                                               if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                               {
                                                                                                                  _loc8_.drawTileOverlay(this.backbuffer,_loc4_,_loc6_ + this.pX,_loc3_ + this.pY,this.point);
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      addr633:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         continue loop14;
                                                                                                      }
                                                                                                   }
                                                                                                   addr514:
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   _loc12_ = Tile(this._config.tiles[_loc11_]);
                                                                                                   _loc13_ = null;
                                                                                                   for each(_loc14_ in this._grids)
                                                                                                   {
                                                                                                      _loc13_ = _loc14_.getBitmapData(_loc12_);
                                                                                                      if(_loc13_ != null)
                                                                                                      {
                                                                                                         break;
                                                                                                      }
                                                                                                   }
                                                                                                   if(!(_loc20_ && Boolean(_loc2_)))
                                                                                                   {
                                                                                                      this.point.x = _loc6_ * this.tileRect.width + this.tileRect.width + _loc12_.xOffset;
                                                                                                      if(_loc19_ || Boolean(_loc1_))
                                                                                                      {
                                                                                                         this.point.y = _loc3_ * this.tileRect.height + this.tileRect.height + _loc12_.yOffset;
                                                                                                         if(_loc20_)
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr514);
                                                                                                      }
                                                                                                   }
                                                                                                   if(_loc13_ != null)
                                                                                                   {
                                                                                                      if(!_loc20_)
                                                                                                      {
                                                                                                         this.backbuffer.copyPixels(_loc13_,this.tileRect,this.point,null,null,true);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr514);
                                                                                                }
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                _loc16_ = this._overlays;
                                                                                                §§goto(addr633);
                                                                                             }
                                                                                             addr567:
                                                                                          }
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          _loc7_++;
                                                                                          §§goto(addr648);
                                                                                       }
                                                                                    }
                                                                                    addr559:
                                                                                    while(true)
                                                                                    {
                                                                                       _loc15_ = §§pop();
                                                                                       if(!(_loc20_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr567);
                                                                                       }
                                                                                       §§goto(addr636);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              §§goto(addr794);
                                                                           }
                                                                           while(true)
                                                                           {
                                                                              _loc4_ = §§pop();
                                                                              if(_loc19_ || Boolean(this))
                                                                              {
                                                                              }
                                                                              §§goto(addr695);
                                                                           }
                                                                        }
                                                                        addr212:
                                                                     }
                                                                  }
                                                                  addr743:
                                                                  this.backbuffer.unlock();
                                                                  if(!_loc20_)
                                                                  {
                                                                     this.canvas.graphics.clear();
                                                                     if(!(_loc20_ && Boolean(_loc2_)))
                                                                     {
                                                                        §§goto(addr759);
                                                                     }
                                                                     §§goto(addr793);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr688:
                                                   }
                                                   _loc15_ = §§pop();
                                                   if(_loc19_)
                                                   {
                                                   }
                                                   §§goto(addr809);
                                                }
                                                addr685:
                                             }
                                             this.canvas.graphics.endFill();
                                             if(!(_loc20_ && Boolean(_loc1_)))
                                             {
                                                §§goto(addr793);
                                             }
                                             §§goto(addr695);
                                          }
                                       }
                                       §§push(this.maxFitTilesY);
                                       if(!(_loc20_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop() + §§pop());
                                          if(_loc20_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr150:
                                          §§push(§§pop());
                                          if(_loc19_ || Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr656);
                                       }
                                       §§goto(addr689);
                                    }
                                 }
                                 §§goto(addr150);
                                 §§push(§§pop() - 1);
                              }
                              while(true)
                              {
                                 §§push(§§pop() >= §§pop());
                                 if(!(_loc20_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr310);
                                 }
                                 §§goto(addr330);
                              }
                           }
                           _loc2_ = §§pop();
                           if(_loc19_ || Boolean(_loc1_))
                           {
                              this.backbuffer.lock();
                              if(_loc19_ || Boolean(_loc2_))
                              {
                                 this.backbuffer.fillRect(this.canvasRect,0);
                                 if(!_loc20_)
                                 {
                                    §§push(this.pY);
                                    if(_loc19_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                       if(!(_loc20_ && Boolean(this)))
                                       {
                                          §§goto(addr201);
                                       }
                                       §§goto(addr688);
                                    }
                                    §§goto(addr325);
                                 }
                                 §§goto(addr212);
                              }
                              §§goto(addr685);
                           }
                           §§goto(addr204);
                        }
                        while(true)
                        {
                           §§goto(addr559);
                        }
                     }
                     _loc16_ = this._overlays;
                     while(true)
                     {
                        §§push(§§hasnext(_loc16_,_loc15_));
                        if(_loc19_)
                        {
                           if(§§pop())
                           {
                              continue;
                           }
                           if(!(_loc20_ && Boolean(this)))
                           {
                              if(_loc19_)
                              {
                                 if(!(_loc20_ && Boolean(this)))
                                 {
                                    §§goto(addr743);
                                 }
                                 §§goto(addr201);
                              }
                              §§goto(addr695);
                           }
                        }
                        break loop0;
                        _loc8_ = §§nextvalue(_loc15_,_loc16_);
                        _loc8_.drawScreenOverlay(this.backbuffer);
                     }
                  }
                  §§goto(addr695);
               }
               break;
               _loc14_ = §§nextvalue(_loc15_,_loc16_);
               _loc14_.executePreJobs();
            }
            while(true)
            {
               if(§§pop())
               {
                  _loc14_ = §§nextvalue(_loc15_,_loc16_);
                  _loc14_.executePostJobs();
                  continue;
               }
               §§goto(addr824);
            }
         }
      }
      
      final public function cleanup(param1:Boolean = false, param2:Boolean = true) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:ITileGrid = null;
         var _loc4_:IOverlay = null;
         var _loc5_:BitmapData = null;
         if(!_loc9_)
         {
            §§push(this._config);
            if(!_loc9_)
            {
               addr42:
               §§push(null);
               if(_loc8_)
               {
                  §§pop().tiles = §§pop();
                  if(_loc8_ || param2)
                  {
                     §§push(this._config);
                  }
               }
               §§pop().map = §§pop();
               if(!_loc9_)
               {
                  this.backbuffer.dispose();
                  if(!(_loc9_ && param2))
                  {
                     this.backbuffer = null;
                     if(_loc9_ && param2)
                     {
                     }
                     addr70:
                     this.canvasRect = null;
                  }
               }
               this.tileRect = null;
               if(!_loc9_)
               {
                  §§goto(addr70);
               }
            }
            §§goto(addr42);
            §§push(null);
         }
         var _loc6_:* = 0;
         var _loc7_:* = this._grids;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(_loc8_)
            {
               if(!§§pop())
               {
                  if(_loc8_ || Boolean(this))
                  {
                     if(!(_loc9_ && param2))
                     {
                        §§goto(addr265);
                     }
                     §§goto(addr257);
                  }
                  if(!_loc9_)
                  {
                     if(_loc8_)
                     {
                        SimpleTile.bitmapDataCache = null;
                        if(_loc8_ || Boolean(_loc3_))
                        {
                        }
                        §§goto(addr265);
                     }
                     §§goto(addr215);
                  }
                  addr257:
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     addr265:
                     if(_loc8_)
                     {
                        if(param1)
                        {
                           if(_loc8_)
                           {
                              §§push(0);
                              if(!(_loc9_ && param1))
                              {
                                 _loc6_ = §§pop();
                                 if(_loc8_)
                                 {
                                    _loc7_ = SimpleTile.bitmapDataCache;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc7_,_loc6_));
                                       if(!(_loc9_ && Boolean(this)))
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc8_ || param2)
                                             {
                                             }
                                             addr256:
                                          }
                                          else
                                          {
                                             _loc5_ = §§nextvalue(_loc6_,_loc7_);
                                             §§push(_loc5_ == null);
                                             if(_loc8_)
                                             {
                                                §§push(!§§pop());
                                                if(_loc8_ || param1)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc8_)
                                                      {
                                                      }
                                                   }
                                                   addr170:
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc9_ && param2))
                                                      {
                                                         addr178:
                                                         _loc5_.dispose();
                                                      }
                                                   }
                                                   continue;
                                                }
                                                addr169:
                                                §§goto(addr170);
                                                §§push(§§pop());
                                             }
                                             §§pop();
                                             if(!_loc9_)
                                             {
                                                §§push(param2);
                                                if(_loc8_)
                                                {
                                                   §§goto(addr169);
                                                }
                                                §§goto(addr170);
                                             }
                                             §§goto(addr178);
                                          }
                                       }
                                       break loop0;
                                       _loc5_ = null;
                                    }
                                 }
                              }
                              addr231:
                              _loc6_ = §§pop();
                              if(!_loc9_)
                              {
                                 _loc7_ = this._overlays;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc7_,_loc6_));
                                    break loop0;
                                 }
                              }
                           }
                           §§goto(addr278);
                        }
                        addr215:
                        if(this.hasEventListener(Event.ADDED_TO_STAGE))
                        {
                           if(!_loc9_)
                           {
                              this.removeEventListener(Event.ADDED_TO_STAGE,this.handleAddedToStageEvent);
                              if(_loc8_)
                              {
                              }
                           }
                        }
                        §§goto(addr231);
                        §§push(0);
                     }
                     if(parent != null)
                     {
                        if(_loc8_ || param2)
                        {
                           parent.removeChild(this);
                        }
                     }
                     §§goto(addr278);
                  }
               }
               _loc3_ = §§nextvalue(_loc6_,_loc7_);
               if(_loc8_)
               {
                  _loc3_.cleanup(param2);
               }
               continue;
               addr278:
               return;
            }
            break;
         }
         while(§§pop())
         {
            _loc4_ = §§nextvalue(_loc6_,_loc7_);
            _loc4_.cleanup();
         }
         §§goto(addr256);
      }
      
      final public function setPosition(param1:int, param2:int) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         if(!_loc6_)
         {
            §§push(this._config.map == null);
            if(_loc5_)
            {
               §§push(!§§pop());
               if(_loc5_)
               {
                  §§push(§§pop());
                  if(!_loc6_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc5_)
                           {
                              §§push(parent == null);
                              if(_loc5_)
                              {
                                 §§push(!§§pop());
                                 if(_loc5_)
                                 {
                                 }
                                 addr131:
                                 §§push(!§§pop());
                                 if(_loc5_)
                                 {
                                    addr134:
                                    if(§§pop())
                                    {
                                       if(!(_loc6_ && Boolean(param2)))
                                       {
                                          §§push(this);
                                          §§push(this.xOffset + this._config.xOffset);
                                          if(!(_loc6_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() / -this._config.tileWidth);
                                          }
                                          §§pop().pX = §§pop();
                                          if(_loc5_)
                                          {
                                             §§push(this);
                                             §§push(this.yOffset + this._config.yOffset);
                                             if(!(_loc6_ && Boolean(_loc3_)))
                                             {
                                                §§push(§§pop() / -this._config.tileHeight);
                                             }
                                             §§pop().pY = §§pop();
                                             if(_loc5_)
                                             {
                                                §§push(this.pX);
                                                if(!(_loc6_ && Boolean(param1)))
                                                {
                                                   §§push(this._config);
                                                   if(_loc5_)
                                                   {
                                                      §§push(§§pop().tileWidth);
                                                      if(!(_loc6_ && Boolean(_loc3_)))
                                                      {
                                                         addr248:
                                                         §§push(§§pop() * §§pop());
                                                         if(!(_loc6_ && Boolean(this)))
                                                         {
                                                            addr287:
                                                            §§push(§§pop());
                                                            if(!(_loc6_ && Boolean(param1)))
                                                            {
                                                               _loc3_ = §§pop();
                                                               if(_loc5_ || Boolean(this))
                                                               {
                                                                  addr238:
                                                                  §§push(this.pY);
                                                                  if(_loc5_)
                                                                  {
                                                                     addr242:
                                                                     §§push(this._config);
                                                                  }
                                                               }
                                                            }
                                                            §§push(this.lastPY);
                                                         }
                                                         §§push(§§pop());
                                                         if(_loc6_)
                                                         {
                                                         }
                                                         §§goto(addr287);
                                                      }
                                                      addr289:
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc5_)
                                                      {
                                                      }
                                                   }
                                                   §§push(§§pop().tileHeight);
                                                   if(!_loc6_)
                                                   {
                                                      addr247:
                                                      §§goto(addr248);
                                                      §§push(§§pop() * §§pop());
                                                   }
                                                   §§goto(addr289);
                                                }
                                                _loc4_ = §§pop();
                                                if(_loc5_)
                                                {
                                                   addr254:
                                                   §§push(this.pX);
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      §§push(this.lastPX);
                                                      if(!_loc6_)
                                                      {
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc5_)
                                                         {
                                                            §§push(!§§pop());
                                                            if(_loc6_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr289);
                                                   }
                                                   §§goto(addr287);
                                                }
                                                addr322:
                                                this.canvas.x = this.xOffset + this._config.xOffset + _loc3_ - this._config.tileWidth;
                                                if(_loc5_)
                                                {
                                                   this.canvas.y = this.yOffset + this._config.yOffset + _loc4_ - this._config.tileHeight;
                                                   if(_loc6_)
                                                   {
                                                   }
                                                }
                                                this.oldXOffset = this.xOffset;
                                                if(_loc6_)
                                                {
                                                }
                                             }
                                          }
                                       }
                                       addr369:
                                       this.oldYOffset = this.yOffset;
                                    }
                                    §§goto(addr373);
                                 }
                                 addr282:
                                 §§pop();
                                 if(_loc5_)
                                 {
                                    addr285:
                                    §§goto(addr287);
                                    §§push(this.pY);
                                 }
                                 this.copyTiles();
                                 if(!(_loc6_ && Boolean(param2)))
                                 {
                                    addr305:
                                    this.lastPX = this.pX;
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr373);
                                 }
                              }
                              addr94:
                              §§push(!§§pop());
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop());
                                 if(_loc6_)
                                 {
                                 }
                                 addr274:
                                 if(!§§pop())
                                 {
                                    if(_loc5_ || Boolean(param2))
                                    {
                                       §§goto(addr282);
                                    }
                                 }
                              }
                           }
                           addr64:
                           this.yOffset = param2;
                           if(_loc5_)
                           {
                              §§push(param1);
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 §§push(this.oldXOffset);
                                 if(!(_loc6_ && Boolean(this)))
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc6_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr94);
                                    }
                                 }
                                 §§goto(addr247);
                              }
                              §§goto(addr242);
                           }
                           §§goto(addr254);
                        }
                        §§goto(addr274);
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                           this.xOffset = param1;
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              §§goto(addr64);
                           }
                           §§goto(addr282);
                        }
                        §§goto(addr285);
                     }
                     addr373:
                     return;
                  }
                  if(!§§pop())
                  {
                     if(_loc5_)
                     {
                        §§pop();
                        if(!_loc6_)
                        {
                           §§push(param2);
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§push(this.oldYOffset);
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc5_)
                                 {
                                    §§goto(addr131);
                                 }
                              }
                              §§goto(addr289);
                           }
                           §§goto(addr242);
                        }
                        §§goto(addr238);
                     }
                     §§goto(addr131);
                  }
                  §§goto(addr134);
               }
               addr293:
               if(§§pop())
               {
                  if(!_loc6_)
                  {
                     §§goto(addr131);
                  }
               }
               §§goto(addr305);
            }
            §§goto(addr293);
            §§push(!§§pop());
         }
         this.lastPY = this.pY;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§goto(addr322);
         }
         §§goto(addr369);
      }
      
      public function getPosition() : Point
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.offsetPoint.x = this.xOffset;
            if(_loc2_)
            {
            }
            §§goto(addr39);
         }
         this.offsetPoint.y = this.yOffset;
         addr39:
         return this.offsetPoint;
      }
      
      final public function get id() : int
      {
         return this._id;
      }
      
      final public function set id(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._id = param1;
         }
      }
      
      public function setViewportDimension(param1:int, param2:int) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:IOverlay = null;
         if(!_loc7_)
         {
            §§push(this._config);
            if(!(_loc7_ && Boolean(param2)))
            {
               §§push(param1);
               if(!(_loc7_ && Boolean(this)))
               {
                  §§pop().viewportWidth = §§pop();
                  addr51:
                  if(_loc6_)
                  {
                     §§push(this._config);
                  }
                  this.createCanvas();
               }
               addr48:
               §§pop().viewportHeight = §§pop();
               if(_loc6_)
               {
                  §§goto(addr51);
               }
            }
            §§goto(addr48);
            §§push(param2);
         }
         for each(_loc3_ in this._overlays)
         {
            if(_loc6_ || Boolean(param2))
            {
               _loc3_.build();
            }
         }
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            this.copyTiles();
         }
      }
      
      public function setTileID(param1:int, param2:int, param3:int) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:IMapElement = null;
         if(_loc6_)
         {
            §§push(param2);
            if(_loc6_)
            {
               §§push(0);
               if(!_loc5_)
               {
                  §§push(§§pop() >= §§pop());
                  if(_loc6_)
                  {
                     §§push(§§pop());
                     if(!_loc5_)
                     {
                        if(§§pop())
                        {
                           addr98:
                           if(!_loc5_)
                           {
                              §§pop();
                              if(_loc6_)
                              {
                                 addr88:
                                 §§push(param2);
                                 if(!_loc5_)
                                 {
                                    §§push(this._config);
                                    if(!(_loc5_ && Boolean(param3)))
                                    {
                                       §§push(§§pop() < §§pop().map.length);
                                       if(_loc6_ || Boolean(param2))
                                       {
                                       }
                                    }
                                    addr112:
                                    §§push(§§pop() < §§pop().map[0].length);
                                    if(_loc6_ || Boolean(this))
                                    {
                                       addr124:
                                       if(§§pop())
                                       {
                                          _loc4_ = this._config.map[param2][param1];
                                          _loc4_.setTileID(param3);
                                          addr125:
                                          if(!(_loc5_ && Boolean(param1)))
                                          {
                                             this.copyTiles();
                                             if(_loc6_ || Boolean(param3))
                                             {
                                                return true;
                                             }
                                          }
                                       }
                                       §§push(false);
                                    }
                                 }
                                 §§push(0);
                              }
                           }
                           if(§§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§pop();
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    addr109:
                                    §§push(param1);
                                 }
                                 §§goto(addr125);
                              }
                           }
                           §§goto(addr124);
                        }
                        §§push(§§pop());
                        if(_loc6_)
                        {
                        }
                        §§goto(addr98);
                     }
                     if(§§pop())
                     {
                        if(_loc6_ || Boolean(param2))
                        {
                           §§pop();
                           if(_loc5_)
                           {
                           }
                           §§goto(addr109);
                        }
                        §§goto(addr124);
                     }
                     §§goto(addr98);
                  }
                  return §§pop();
               }
               §§push(§§pop() >= §§pop());
               if(!(_loc5_ && Boolean(param2)))
               {
                  §§goto(addr98);
               }
               §§goto(addr124);
            }
            addr110:
            §§goto(addr112);
            §§push(this._config);
         }
         §§push(param1);
         if(!(_loc5_ && Boolean(param3)))
         {
            §§goto(addr88);
         }
         §§goto(addr110);
      }
   }
}

