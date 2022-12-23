select  
  ref_7.student_id4 as c0, 
  ref_4.xxxxxxxx as c1, 
  ref_22.student_id2 as c2, 
  ref_18.student_id as c3
from 
  students as ref_0
      right join (select  
              ref_1.student_id as c0
            from 
              students as ref_1
            where ref_1.student_id LIKE
-- 1295807322
 ref_1.student_id3) as subq_0
        inner join students3 as ref_2
          right join students3 as ref_3
              left join students3 as ref_4
                  inner join students as ref_5
                  on (ref_4.xxxxxxxx >
-- 661067997
 ref_4.xxxxxxxx)
                left join students as ref_6
                on (ref_5.student_id AND
-- 64514154
 86)
              on ((ref_3.student_id4 >
-- 1100549177
 ref_3.student_id4) 
                  or ((ref_3.ttt >=
-- 769003968
 ref_3.ttt) 
                    and (((1<>1)) 
                      or ((1<>1)))))
            inner join students3 as ref_7
              left join students as ref_8
              on (ref_7.xxxxxxxx >=
-- 1774915278
 7)
            on (ref_5.student_id = ref_7.student_id4 )
          on ((ref_3.ttt &&
-- 771061198
 ref_7.xxxxxxxx) 
              or (57 is NULL))
        on (ref_4.ttt %
-- 1971428778
 ref_5.student_id)
      on (ref_5.student_id3 >=
-- 587044853
 38)
    inner join (select  
            ref_13.student_id3 as c0
          from 
            students as ref_9
                left join students3 as ref_10
                  inner join students3 as ref_11
                  on (ref_10.student_id4 = ref_11.student_id4 )
                on (ref_9.student_id3 = ref_11.student_id4 )
              inner join students3 as ref_12
                right join students as ref_13
                on (ref_12.student_id4 = ref_13.student_id )
              on ((select student_id from students)
                     LIKE
-- 1295807322
 ref_9.student_id)
          where ref_12.xxxxxxxx <=
-- 238178591
 ref_12.ttt) as subq_1
      left join students as ref_14
            left join students as ref_15
              left join students3 as ref_16
                  inner join students as ref_17
                  on (ref_17.student_id2 /
-- 1055798844
 ref_16.ttt)
                inner join students as ref_18
                on (ref_16.ttt AND
-- 218007792
 null)
              on (ref_18.student_id is not NULL)
            on ((1=1))
          left join students3 as ref_19
            left join students3 as ref_20
            on (ref_20.ttt >
-- 167675529
 ref_20.xxxxxxxx)
          on (ref_14.student_id2 = ref_20.student_id4 )
        left join students3 as ref_21
          inner join students as ref_22
          on (ref_21.ttt ^
-- 916900482
 ref_21.xxxxxxxx)
        on (ref_16.ttt LIKE
-- 972776057
 ref_20.student_id4)
      on (ref_20.xxxxxxxx <=
-- 238178591
 ref_19.ttt)
    on (((ref_18.student_id3 !=
-- 346034021
 ref_3.ttt) 
          and ((ref_4.xxxxxxxx |
-- 51558610
 ref_3.xxxxxxxx) 
            and (ref_5.student_id MOD
-- 634539887
 ref_20.ttt))) 
        or (ref_0.student_id3 =
-- 1348190464
 ref_16.ttt))
where case when coalesce(ref_14.student_id,
        ref_5.student_id2) %
-- 1549955102
 VALUES
-- 1838877289
(
        ref_21.xxxxxxxx) then BIN_TO_UUID
-- 1993231105
(
      ref_20.ttt,
      ref_3.student_id4) else BIN_TO_UUID
-- 1993231105
(
      ref_20.ttt,
      ref_3.student_id4) end
     <
-- 553718508
 ref_20.ttt