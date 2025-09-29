package net.sakri.flash.bitmap
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BitmapEdgeScanner
   {
      protected var _scan_points:Vector.<Point>;
      
      protected var _variations:Object;
      
      protected var _target:BitmapData;
      
      protected var _grid:String;
      
      protected var _position:Point;
      
      public function BitmapEdgeScanner(param1:BitmapData)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._scan_points = Vector.<Point>([new Point(-1,-1),new Point(0,-1),new Point(1,-1),new Point(-1,0),new Point(0,0),new Point(1,0),new Point(-1,1),new Point(0,1),new Point(1,1)]);
            if(_loc3_ || Boolean(param1))
            {
               this._variations = {
                  "000110110":new Point(0,1),
                  "111110000":new Point(-1,0),
                  "111011011":new Point(0,-1),
                  "111111110":new Point(0,1),
                  "100111111":new Point(1,0),
                  "011011011":new Point(0,-1),
                  "011011000":new Point(0,-1),
                  "110111111":new Point(1,0),
                  "011011111":new Point(0,-1),
                  "000111111":new Point(1,0),
                  "110110100":new Point(-1,0),
                  "111111000":new Point(-1,0),
                  "111111001":new Point(-1,0),
                  "111110100":new Point(-1,0),
                  "100110110":new Point(0,1),
                  "100110111":new Point(0,1),
                  "000110111":new Point(0,1),
                  "011111111":new Point(0,-1),
                  "000011011":new Point(1,0),
                  "110110110":new Point(0,1),
                  "110110111":new Point(0,1),
                  "011011001":new Point(0,-1),
                  "111011000":new Point(0,-1),
                  "111111011":new Point(-1,0),
                  "000011111":new Point(1,0),
                  "111110110":new Point(0,1),
                  "110110000":new Point(-1,0),
                  "001011111":new Point(1,0),
                  "001111111":new Point(1,0),
                  "111011001":new Point(0,-1),
                  "001011011":new Point(1,0),
                  "111111100":new Point(-1,0),
                  "001110110":new Point(0,1),
                  "110110001":new Point(-1,0),
                  "100011011":new Point(1,0),
                  "011011100":new Point(0,-1)
               };
               if(_loc3_)
               {
                  super();
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr273);
         }
         this.reset(param1);
         addr273:
      }
      
      public function getCurrentGrid() : String
      {
         return this._grid + "";
      }
      
      public function get position() : Point
      {
         return this._position;
      }
      
      public function reset(param1:BitmapData) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._grid = "";
            if(_loc3_)
            {
            }
            §§goto(addr29);
         }
         this._target = param1;
         addr29:
      }
      
      public function moveTo(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._position = param1;
            if(_loc3_)
            {
               this.updateScanGrid();
            }
         }
      }
      
      protected function updateScanGrid() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Point = null;
         if(!_loc4_)
         {
            this._grid = "";
         }
         var _loc2_:* = 0;
         while(_loc2_ < 9)
         {
            _loc1_ = this._scan_points[_loc2_];
            if(!(_loc4_ && _loc3_))
            {
               §§push(this);
               §§push(this._grid);
               if(!_loc4_)
               {
                  addr87:
                  if(this._target.getPixel32(this._position.x + _loc1_.x,this._position.y + _loc1_.y) <= 0)
                  {
                     §§push("0");
                  }
                  §§pop()._grid = §§pop() + §§pop();
                  if(_loc4_)
                  {
                     continue;
                  }
               }
               §§push("1");
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§push(§§pop());
               }
               else
               {
                  §§goto(addr87);
               }
               §§goto(addr87);
            }
            §§push(_loc2_);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(uint(§§pop() + 1));
            }
            _loc2_ = §§pop();
         }
      }
      
      public function getNextEdgePoint() : Point
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Point = this._variations[this._grid];
         if(_loc2_)
         {
            if(_loc1_ == null)
            {
               if(_loc2_ || _loc2_)
               {
                  throw new Error("BitmapEdgeScanner Error : _grid:" + this._grid + " , not found in _variations");
               }
            }
         }
         return new Point(this._position.x + _loc1_.x,this._position.y + _loc1_.y);
      }
   }
}

