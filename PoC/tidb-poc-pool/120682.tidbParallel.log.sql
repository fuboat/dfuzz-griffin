select  
  JSON_ARRAY
-- 1753779927
(
    ref_7.xxxxxxxx,
    ref_3.ttt) as c0, 
  ref_0.student_id2 as c1, 
  nullif(ref_5.xxxxxxxx,
    nullif(ref_5.xxxxxxxx,
      ref_7.xxxxxxxx)) as c2, 
  JSON_MERGE_PRESERVE
-- 269365760
(
    PERIOD_ADD
-- 1265989390
(
      case when ref_3.xxxxxxxx XOR
-- 1336092622
 ref_2.xxxxxxxx then ref_5.ttt else ref_5.ttt end
        ,
      case when ref_8.student_id2 %
-- 412776091
 ref_3.student_id4 then ref_3.ttt else ref_3.ttt end
        ),
    (select student_id4 from students3)
      ) as c3, 
  ref_3.ttt as c4, 
  ref_7.xxxxxxxx as c5, 
  ref_7.ttt as c6, 
  ref_6.student_id as c7
from 
  students as ref_0
            right join students as ref_1
              inner join students3 as ref_2
                inner join students3 as ref_3
                on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
              on (ref_1.student_id2 &
-- 752392754
 ref_1.student_id2)
            on (ref_0.student_id3 = ref_3.student_id4 )
          right join students as ref_4
          on (ref_0.student_id2 = ref_4.student_id )
        inner join students3 as ref_5
          left join students as ref_6
            inner join students3 as ref_7
            on (ref_6.student_id = ref_7.student_id4 )
          on (((((1=1)) 
                  or (ref_7.student_id4 is NULL)) 
                or ((1<>1))) 
              or ((ref_6.student_id2 &
-- 1780695788
 ref_5.ttt) 
                or (ref_5.ttt >=
-- 982936784
 ref_5.ttt)))
        on (ref_1.student_id <=
-- 1473442062
 2)
      inner join students as ref_8
      on (ref_7.xxxxxxxx *
-- 8936987
 ref_5.student_id4)
    inner join (select  
          ref_9.student_id as c0, 
          ref_9.student_id3 as c1, 
          ref_9.student_id3 as c2, 
          ref_9.student_id as c3, 
          ref_9.student_id2 as c4, 
          ref_9.student_id as c5, 
          ref_9.student_id2 as c6, 
          ref_9.student_id3 as c7, 
          ref_9.student_id2 as c8, 
          ref_9.student_id as c9
        from 
          students as ref_9
        where ((((1<>1)) 
              or ((((1=1)) 
                  and ((ref_9.student_id is NULL) 
                    or (ref_9.student_id2 is NULL))) 
                or ((1=1)))) 
            and (EXISTS (
              select  
                  ref_10.student_id as c0, 
                  ref_10.student_id as c1, 
                  ref_9.student_id as c2, 
                  ref_10.student_id as c3, 
                  ref_10.student_id2 as c4, 
                  ref_9.student_id3 as c5, 
                  ref_9.student_id3 as c6, 
                  ref_9.student_id3 as c7, 
                  ref_10.student_id as c8, 
                  ref_10.student_id3 as c9
                from 
                  students as ref_10
                where (select xxxxxxxx from students3)
                     =
-- 917679292
 null))) 
          or (ref_9.student_id2 *
-- 1231192379
 ref_9.student_id)) as subq_0
    on ((1=1))
where (((93 is not NULL) 
      and (subq_0.c1 is not NULL)) 
    and (ref_3.ttt ||
-- 76593093
 VALUES
-- 925357509
(
        ref_2.ttt))) 
  or ((case when ref_6.student_id2 is NULL then ref_7.ttt else ref_7.ttt end
         <
-- 480298490
 ref_4.student_id3) 
    and ((ref_4.student_id2 |
-- 1344593499
 ref_3.ttt) 
      and (subq_0.c0 is not NULL)))