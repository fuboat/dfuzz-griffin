WITH 
jennifer_0 AS (select distinct 
    ref_0.student_id3 as c0, 
    ref_0.student_id3 as c1
  from 
    students as ref_0
  where ref_0.student_id2 LIKE
-- 1617305843
 null), 

jennifer_1 AS (select  
    subq_0.c3 as c0
  from 
    (select  
          ref_4.xxxxxxxx as c0, 
          70 as c1, 
          ref_3.student_id4 as c2, 
          ref_4.student_id4 as c3, 
          ref_3.student_id4 as c4
        from 
          students as ref_1
            inner join students as ref_2
              right join students3 as ref_3
                inner join students3 as ref_4
                on (ref_4.ttt |
-- 261360755
 ref_4.student_id4)
              on ((select student_id from students)
                     |
-- 1561397607
 ref_3.student_id4)
            on (null <=
-- 501797827
 ref_4.xxxxxxxx)
        where ref_4.ttt *
-- 935871402
 (select student_id from students)
            ) as subq_0
  where (subq_0.c4 XOR
-- 1022450290
 subq_0.c0) 
    or ((((select xxxxxxxx from students3)
             is NULL) 
        and ((1=1))) 
      or ((rtrim
-- 1720730976
(
            subq_0.c0) |
-- 1007378125
 subq_0.c0) 
        or (subq_0.c0 >
-- 1597229291
 (select ttt from students3)
            )))), 

jennifer_2 AS (select  
    ref_6.ttt as c0, 
    case when ref_5.student_id ^
-- 344323580
 ref_6.xxxxxxxx then ref_5.student_id else ref_5.student_id end
       as c1, 
    45 as c2, 
    case when ref_6.ttt %
-- 684714733
 ref_6.xxxxxxxx then ref_5.student_id else ref_5.student_id end
       as c3
  from 
    students as ref_5
      inner join students3 as ref_6
      on ((ref_6.xxxxxxxx LIKE
-- 985119375
 ref_6.student_id4) 
          and (ref_6.xxxxxxxx /
-- 350091751
 ref_6.ttt))
  where (ref_6.student_id4 AND
-- 373565109
 ref_6.xxxxxxxx) 
    or (ref_6.xxxxxxxx ||
-- 1883307750
 ref_6.ttt)), 

jennifer_3 AS (select  
    ref_7.student_id2 as c0
  from 
    students as ref_7
      right join (select  
            ref_8.student_id4 as c0, 
            ref_8.student_id4 as c1, 
            ref_8.ttt as c2, 
            ref_8.xxxxxxxx as c3
          from 
            students3 as ref_8
          where (ref_8.xxxxxxxx >
-- 1597229291
 ref_8.ttt) 
            or ((ref_8.xxxxxxxx OR
-- 2134627803
 ref_8.ttt) 
              or ((1<>1)))) as subq_1
      on (subq_1.c1 %
-- 1170388403
 subq_1.c2)
  where ((select student_id from students)
         /
-- 629248671
 subq_1.c0) 
    or ((1=1))), 

jennifer_4 AS (select  
    ref_9.xxxxxxxx as c0
  from 
    students3 as ref_9
  where (EXISTS (
      select  
          ref_9.ttt as c0, 
          ref_11.xxxxxxxx as c1, 
          ref_9.student_id4 as c2, 
          ref_9.xxxxxxxx as c3, 
          ref_11.xxxxxxxx as c4, 
          2 as c5
        from 
          students as ref_10
            left join students3 as ref_11
            on (ref_10.student_id2 = ref_11.student_id4 )
        where EXISTS (
          select  
              ref_13.student_id2 as c0, 
              ref_13.student_id3 as c1, 
              73 as c2
            from 
              students3 as ref_12
                right join students as ref_13
                on (ref_12.student_id4 = ref_13.student_id )
            where (ref_13.student_id2 is NULL) 
              or ((ref_9.ttt ^
-- 2142068427
 ref_11.xxxxxxxx) 
                and ((1<>1)))))) 
    and (EXISTS (
      select  
          case when (ref_14.student_id4 LIKE
-- 1617305843
 ref_14.xxxxxxxx) 
              or (ref_9.student_id4 &
-- 1615167308
 ref_14.student_id4) then ref_9.ttt else ref_9.ttt end
             as c0, 
          ref_9.xxxxxxxx as c1, 
          ref_9.ttt as c2, 
          ref_9.xxxxxxxx as c3, 
          ref_14.ttt as c4
        from 
          students3 as ref_14
        where ref_14.student_id4 &&
-- 1885699776
 null))), 

jennifer_5 AS (select  
    TIME_TO_SEC
-- 533657236
(
      ref_15.student_id4) as c0
  from 
    students3 as ref_15
  where ref_15.student_id4 &
-- 466805858
 ref_15.ttt)
select  
    ref_16.c0 as c0, 
    34 as c1, 
    ref_16.c0 as c2, 
    ref_17.c0 as c3, 
    ref_16.c0 as c4, 
    ref_17.c0 as c5, 
    ref_16.c0 as c6, 
    ref_17.c0 as c7, 
    ref_17.c0 as c8, 
    ref_16.c0 as c9, 
    ref_17.c1 as c10, 
    coalesce(ref_17.c0,
      ref_17.c1) as c11, 
    case when ref_16.c0 is not NULL then case when (ref_17.c1 *
-- 1217476218
 ref_16.c0) 
          and (null &
-- 1726579530
 (select ttt from students3)
              ) then ref_16.c0 else ref_16.c0 end
         else case when (ref_17.c1 *
-- 1217476218
 ref_16.c0) 
          and (null &
-- 1726579530
 (select ttt from students3)
              ) then ref_16.c0 else ref_16.c0 end
         end
       as c12, 
    ref_16.c0 as c13
  from 
    jennifer_4 as ref_16
      left join jennifer_0 as ref_17
      on (ref_16.c0 OR
-- 2134627803
 (select ttt from students3)
            )
  where case when ref_16.c0 OR
-- 2134627803
 (select ttt from students3)
           then VALUES
-- 546299808
(
        ref_17.c0) else VALUES
-- 546299808
(
        ref_17.c0) end
       MOD
-- 1321185876
 ref_17.c0
