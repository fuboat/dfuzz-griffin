select  
  71 as c0, 
  case when ref_3.ttt >=
-- 605419535
 ref_2.student_id then ref_0.student_id2 else ref_0.student_id2 end
     as c1, 
  case when ref_4.ttt >
-- 865640296
 ref_5.ttt then ref_0.student_id else ref_0.student_id end
     as c2, 
  ref_1.student_id4 as c3, 
  ref_2.student_id3 as c4
from 
  students as ref_0
      left join students3 as ref_1
          inner join students as ref_2
            right join students3 as ref_3
              inner join students3 as ref_4
                left join students3 as ref_5
                on (ref_4.ttt AND
-- 7937732
 ref_4.student_id4)
              on (ref_4.xxxxxxxx *
-- 1991516270
 null)
            on (ref_5.student_id4 ^
-- 1117667944
 (select ttt from students3)
                  )
          on ((select ttt from students3)
                 ^
-- 232970514
 ref_3.ttt)
        left join students as ref_6
        on (ref_3.xxxxxxxx ||
-- 227068632
 (select ttt from students3)
              )
      on (ref_0.student_id3 = ref_2.student_id )
    right join (select  
          ref_7.student_id4 as c0, 
          ref_7.student_id4 as c1, 
          ref_7.student_id4 as c2
        from 
          students3 as ref_7
        where (ref_7.ttt &
-- 1526901068
 ref_7.student_id4) 
          and ((1<>1))) as subq_0
    on ((VALUES
-- 1993393988
(
            ref_0.student_id2) >=
-- 418775270
 ref_5.xxxxxxxx) 
        and (ref_3.xxxxxxxx |
-- 404726037
 ref_1.xxxxxxxx))
where case when EXISTS (
      select  
          ref_1.xxxxxxxx as c0, 
          ref_3.student_id4 as c1, 
          ref_1.ttt as c2, 
          ref_2.student_id2 as c3, 
          ref_3.ttt as c4, 
          ref_9.student_id as c5, 
          ref_11.student_id2 as c6, 
          ref_8.ttt as c7, 
          ref_1.ttt as c8, 
          ref_3.xxxxxxxx as c9, 
          ref_0.student_id3 as c10, 
          ref_10.student_id2 as c11, 
          ref_0.student_id3 as c12, 
          ref_5.ttt as c13, 
          ref_1.ttt as c14, 
          ref_5.student_id4 as c15, 
          ref_11.student_id as c16, 
          ref_5.ttt as c17, 
          ref_5.student_id4 as c18, 
          ref_6.student_id2 as c19
        from 
          students3 as ref_8
            inner join students as ref_9
              left join students as ref_10
                right join students as ref_11
                on (ref_3.xxxxxxxx %
-- 397461481
 ref_1.xxxxxxxx)
              on (ref_9.student_id3 = ref_10.student_id )
            on (ref_6.student_id <>
-- 1443911745
 ref_8.ttt)
        where (ref_8.xxxxxxxx MOD
-- 1146162141
 (select ttt from students3)
              ) 
          or (ref_10.student_id3 /
-- 1372914363
 null)) then subq_0.c1 else subq_0.c1 end
     XOR
-- 236300691
 ref_4.xxxxxxxx