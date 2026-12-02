function psc_readexecute_array( _ar )
{
	var _tempvars = array_create(999, 0);
	for (var i = 0; i < array_length(_ar); i++)
	{
		var _str = _ar[i];
		if string_starts_with(_str, ">")
		{
			//variables
			if string_char_at(_str, 2) == "-"
			{
				//>-1-=0-
				//>-1-+3-
				//Temporary variable 1 is now zero plus 3
				//>-1-+-3-
				//Temporary variable 1 is now zero plus the third variable
				var _ic = true;
				var _ich = 0;
				var _var = "";
				while _ic
				{
					if string_char_at(_str, _ich + 3) != "-"
					{
						_var = _var + string_char_at(_str, _ich + 3);
					}
					else
					{
						_ic = false;
					};
					_ich++;
				};
				if string_char_at(_str, 3 + _ich) == "="
				{
					if string_char_at(_str, 4 + _ich) == "-"
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 4) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 4);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] = _tempvars[int64(_num)]
					}
					else
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 3) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 3);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] = int64(_num);
					};
				}
				else if string_char_at(_str, 3 + _ich) == "+"
				{
					if string_char_at(_str, 4 + _ich) == "-"
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 4) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 4);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] += _tempvars[int64(_num)]
					}
					else
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 3) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 3);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] += int64(_num);
					};
				}
				else if string_char_at(_str, 3 + _ich) == "*"
				{
					if string_char_at(_str, 4 + _ich) == "-"
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 4) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 4);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] *= _tempvars[int64(_num)]
					}
					else
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 3) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 3);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] *= int64(_num);
					};
				}
				else if string_char_at(_str, 3 + _ich) == "/"
				{
					if string_char_at(_str, 4 + _ich) == "-"
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 4) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 4);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] /= _tempvars[int64(_num)]
					}
					else
					{
						var _ic = true;
						var _num = "";
						_ich++;
						while _ic
						{
							if string_char_at(_str, _ich + 3) != "-"
							{
								_num = _num + string_char_at(_str, _ich + 3);
							}
							else
							{
								_ic = false;
							};
							_ich++;
						};
						_tempvars[int64(_var)] /= int64(_num);
					};
				};
			};
			if string_char_at(_str, 2) == "="
			{
				//>=9-9-
				//Object variable 9 = temporary 9
				var _ic = true;
				var _ich = 0;
				var _var = "";
				while _ic
				{
					if string_char_at(_str, _ich + 3) != "-"
					{
						_var = _var + string_char_at(_str, _ich + 3);
					}
					else
					{
						_ic = false;
					};
					_ich++;
				};
				var _num = "";
				var _ic = true;
				while _ic
				{
					if string_char_at(_str, _ich + 3) != "-"
					{
						_num = _num + string_char_at(_str, _ich + 3);
					}
					else
					{
						_ic = false;
					};
					_ich++;
				};
				objvars[int64(_var)] = _tempvars[int64(_num)];
			};
		}
		else if string_starts_with(_str, "-")
		{
			//Set temporary variable to object variable
			//-8-9-
			//temporary 8 = Object variable 9
			var _ic = true;
			var _ich = 0;
			var _var = "";
			while _ic
			{
				if string_char_at(_str, _ich + 2) != "-"
				{
					_var = _var + string_char_at(_str, _ich + 2);
				}
				else
				{
					_ic = false;
				};
				_ich++;
			};
			var _num = "";
			var _ic = true;
			while _ic
			{
				if string_char_at(_str, _ich + 2) != "-"
				{
					_num = _num + string_char_at(_str, _ich + 2);
				}
				else
				{
					_ic = false;
				};
				_ich++;
			};
			//-8-x-
			//-8-y-
			//-8-a-
			if _num == "x"
			{
				_tempvars[int64(_var)] = x;
			}
			else if _num == "y"
			{
				_tempvars[int64(_var)] = y;
			}
			else if _num == "a"
			{
				_tempvars[int64(_var)] = image_angle;
			}
			else if _num == "ix"
			{
				_tempvars[int64(_var)] = image_xscale;
			}
			else if _num == "iy"
			{
				_tempvars[int64(_var)] = image_yscale;
			}
			else if _num == "mx"
			{
				_tempvars[int64(_var)] = mouse_x;
			}
			else if _num == "my"
			{
				_tempvars[int64(_var)] = mouse_y;
			}
			else
			{
				_tempvars[int64(_var)] = objvars[int64(_num)];
			};
		}
		else if string_starts_with(_str, "#")
		{
			//#xto-x-
			//#yto-y-
			//#ato-a-
			//#ixto-ix-
			//#iyto-iy-
			//#chtouching-v-
			//#drawsp-s-x-y-a-
			//#draw-
			
			//#xto-_1-
			
			var _pos = 2;
			var _funct = psc_checknext(2, _str);
			
			if _funct == "xto"
			{
				var _val = psc_checknext(6, _str);
				x = psc_numbercheckout(_val, _tempvars);
			}
			else if _funct == "yto"
			{
				var _val = psc_checknext(6, _str);
				y = psc_numbercheckout(_val, _tempvars);
			}
			else if _funct == "ato"
			{
				var _val = psc_checknext(6, _str);
				image_angle = psc_numbercheckout(_val, _tempvars);
			}
			else if _funct == "ixto"
			{
				var _val = psc_checknext(7, _str);
				image_xscale = psc_numbercheckout(_val, _tempvars);
			}
			else if _funct == "iyto"
			{
				var _val = psc_checknext(7, _str);
				image_yscale = psc_numbercheckout(_val, _tempvars);
			}
			else if _funct == "drawsp"
			{
				_pos += string_length(_funct) + 1;
				var _s = psc_checknext(_pos, _str);
				_pos += string_length(_s) + 1;
				
				var _dx = psc_checknext(_pos, _str);
				_pos += string_length(_dx) + 1;
				
				var _dy = psc_checknext(_pos, _str);
				_pos += string_length(_dy) + 1;
				
				var _da = psc_checknext(_pos, _str);
				
				var _spr_idx = int64(psc_numbercheckout(_s, _tempvars));
				draw_sprite_ext(spritesassigned[_spr_idx], 0, psc_numbercheckout(_dx, _tempvars), psc_numbercheckout(_dy, _tempvars), image_xscale, image_yscale, psc_numbercheckout(_da, _tempvars), image_blend, image_alpha);
			}
			else if _funct == "draw"
			{
				draw_sprite(spritesassigned[0], 0, x, y);
			}
		}
		else if string_starts_with(_str, "?")
		{
			//Input
			if string_char_at(_str, 2) == "i"
			{
				//?i`d
				//?ia
				if string_char_at(_str, 3) != "`" 
				{
					if !keyboard_check(ord(string_char_at(_str, 3)))
					{
						i++;
					};
				}
				else
				{
					if string_char_at(_str, 4) == "d"
					{
						if !keyboard_check(vk_right)
						{
							i++;
						};
					}
					else if string_char_at(_str, 4) == "a"
					{
						if !keyboard_check(vk_left)
						{
							i++;
						};
					}
					else if string_char_at(_str, 4) == "s"
					{
						if !keyboard_check(vk_down)
						{
							i++;
						};
					}
					else
					{
						if !keyboard_check(vk_up)
						{
							i++;
						};
					};
				}
			}
			else if string_char_at(_str, 2) == "p"
			{
				if string_char_at(_str, 3) != "`" 
				{
					if !keyboard_check_pressed(ord(string_char_at(_str, 3)))
					{
						i++;
					};
				}
				else
				{
					if string_char_at(_str, 4) == "d"
					{
						if !keyboard_check_pressed(vk_right)
						{
							i++;
						};
					}
					else if string_char_at(_str, 4) == "a"
					{
						if !keyboard_check_pressed(vk_left)
						{
							i++;
						};
					}
					else if string_char_at(_str, 4) == "s"
					{
						if !keyboard_check_pressed(vk_down)
						{
							i++;
						};
					}
					else
					{
						if !keyboard_check_pressed(vk_up)
						{
							i++;
						};
					};
				}
			}
			else if string_char_at(_str, 2) == "t"
			{
				//?t-wall_obj-
				var _obj = asset_get_index(psc_checknext(4, _str));
				if !place_meeting(x, y, _obj)
				{
					i++;
				};
			}
			else
			{
				//Check
				var _pos = 2;
				var _lstr = psc_checknext(_pos, _str);
				_pos += string_length(_lstr) + 1;
				
				var _cmp = string_char_at(_str, _pos);
				_pos += 2;
				
				var _rstr = psc_checknext(_pos, _str);
				
				var _lval  = psc_numbercheckout(_lstr, _tempvars);
				var _rval = psc_numbercheckout(_rstr, _tempvars);
				
				var _passed = false;
				if _cmp == ">"
				{
					_passed = _lval > _rval;
				}
				else if _cmp == "<"
				{
					_passed = _lval < _rval;
				}
				else if _cmp == "="
				{
					_passed = _lval == _rval;
				};
				if !_passed
				{
					i++;
				};
			};
		}
		else if string_starts_with(_str, "/")
		{
			//Comments!!!!
			//So nothing here.
		}
		else
		{
			//aaaaaaa
		};
	};
};

function psc_checknext( _added, _str )
{
	var _ic = true;
	var _res = "";
	var _ich = 0;
	while _ic
	{
		if string_char_at(_str, _ich + _added) != "-"
		{
			_res = _res + string_char_at(_str, _ich + _added);
		}
		else
		{
			_ic = false;
		};
		_ich++;
	};
	return _res;
};

function psc_numbercheckout( _num, _aar )
{
	_num = string(_num);
	if _num == "x"
	{
		return x;
	}
	else if _num == "y"
	{
		return y;
	}
	else if _num == "a"
	{
		return image_angle;
	}
	else if _num == "ix"
	{
		return image_xscale;
	}
	else if _num == "iy"
	{
		return image_yscale;
	}
	else if _num == "mx"
	{
		return mouse_x;
	}
	else if _num == "my"
	{
		return mouse_y;
	}
	else if string_starts_with(_num, "_")
	{
		_num = string_delete(_num, 1, 1)
		return _aar[int64(_num)];
	}
	else
	{
		return real(_num);
	};
};

function psc_readexecute_array_init( _ar )
{
	objvars = array_create(999, 0);
	if !variable_instance_exists(id, "spritesassigned") || !is_array(spritesassigned)
	{
		spritesassigned = array_create(1, sprite_index);
	};
	psc_readexecute_array( _ar );
};