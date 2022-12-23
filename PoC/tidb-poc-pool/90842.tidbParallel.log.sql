WITH 
jennifer_0 AS (select  
    ref_5.student_id as c0, 
    ref_4.student_id4 as c1, 
    ref_1.student_id2 as c2, 
    subq_0.c3 as c3, 
    ref_8.xxxxxxxx as c4, 
    ref_5.student_id2 as c5
  from 
    students3 as ref_0
                right join students as ref_1
                on ((1=1))
              left join students3 as ref_2
                  inner join students3 as ref_3
                  on (ref_2.student_id4 ^
-- 1312496221
 ref_3.xxxxxxxx)
                left join students3 as ref_4
                on (ref_2.xxxxxxxx &&
-- 1371866799
 ref_3.xxxxxxxx)
              on (ref_2.ttt &
-- 1338231867
 ref_0.ttt)
            left join students as ref_5
            on (ref_0.xxxxxxxx MOD
-- 1005599731
 ref_0.ttt)
          right join students as ref_6
              right join students as ref_7
                  right join students3 as ref_8
                  on (ref_7.student_id2 ||
-- 1130977433
 ref_8.ttt)
                left join students as ref_9
                  inner join students3 as ref_10
                  on (ref_9.student_id = ref_10.student_id4 )
                on (ref_8.ttt &&
-- 2089307322
 ref_10.xxxxxxxx)
              on (EXISTS (
                  select  
                      ref_10.student_id4 as c0, 
                      ref_8.ttt as c1
                    from 
                      students as ref_11
                    where (1=1)))
            right join students as ref_12
            on (ref_8.ttt <>
-- 772865196
 ref_8.ttt)
          on (ref_4.student_id4 = ref_8.student_id4 )
        inner join (select  
                ref_13.student_id2 as c0, 
                ref_13.student_id3 as c1, 
                ref_13.student_id2 as c2, 
                ref_13.student_id2 as c3, 
                ref_13.student_id2 as c4, 
                ref_13.student_id2 as c5, 
                ref_13.student_id as c6, 
                ref_13.student_id3 as c7, 
                (select student_id3 from students)
                   as c8
              from 
                students as ref_13
              where (1<>1)) as subq_0
          left join students3 as ref_14
              left join students3 as ref_15
                left join students3 as ref_16
                on (ref_15.student_id4 LIKE
-- 2092917919
 ref_15.xxxxxxxx)
              on (ref_16.ttt LIKE
-- 634539887
 ref_16.ttt)
            right join students3 as ref_17
              right join students as ref_18
              on (ref_17.student_id4 = ref_18.student_id )
            on (ref_16.student_id4 = ref_18.student_id )
          on (ref_14.student_id4 ||
-- 1716437861
 ref_14.xxxxxxxx)
        on (ref_0.ttt MOD
-- 1654516394
 ref_8.xxxxxxxx)
      right join (select  
            ref_19.ttt as c0, 
            ref_19.ttt as c1, 
            ref_19.xxxxxxxx as c2, 
            ref_19.student_id4 as c3, 
            ref_19.ttt as c4, 
            ref_19.xxxxxxxx as c5
          from 
            students3 as ref_19
          where ref_19.student_id4 &
-- 48383758
 ref_19.student_id4) as subq_1
      on (ref_4.student_id4 is not NULL)
  where coalesce(ref_4.student_id4,
      ref_1.student_id3) <>
-- 1618544319
 ref_8.xxxxxxxx), 

jennifer_1 AS (select  
    ref_22.student_id2 as c0, 
    ref_20.ttt as c1, 
    (select student_id3 from students)
       as c2, 
    ref_20.xxxxxxxx as c3, 
    ref_21.student_id3 as c4, 
    ref_22.student_id3 as c5, 
    ref_22.student_id2 as c6, 
    nullif(ref_21.student_id2,
      ref_22.student_id) as c7, 
    ref_23.student_id3 as c8, 
    ref_23.student_id3 as c9
  from 
    students3 as ref_20
          inner join students as ref_21
          on (ref_20.student_id4 = ref_21.student_id )
        inner join students as ref_22
        on (ref_20.ttt ||
-- 888093974
 ref_22.student_id3)
      right join students as ref_23
      on ((ref_20.xxxxxxxx >
-- 179264119
 ref_21.student_id3) 
          and ((ref_20.ttt MOD
-- 1496280432
 ref_23.student_id2) 
            and (ref_23.student_id2 is not NULL)))
  where VALUES
-- 358355672
(
      ref_20.xxxxxxxx) OR
-- 420253647
 ref_22.student_id2)
select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_24.c2 as c0
        from 
          jennifer_1 as ref_24
        where ref_24.c2 OR
-- 1833639755
 case when ref_24.c9 <>
-- 547064415
 ref_24.c1 then ref_24.c3 else ref_24.c3 end
            ) as subq_2
  where ((subq_2.c0 ||
-- 1969805386
 subq_2.c0) 
      and ((select ttt from students3)
           >=
-- 1815351553
 case when (subq_2.c0 ||
-- 1969805386
 subq_2.c0) 
            and ((1<>1)) then case when EXISTS (
              select  
                  subq_2.c0 as c0, 
                  subq_2.c0 as c1, 
                  subq_2.c0 as c2, 
                  ref_25.xxxxxxxx as c3
                from 
                  students3 as ref_25
                where ref_25.ttt LIKE
-- 634539887
 ref_25.ttt) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when EXISTS (
              select  
                  subq_2.c0 as c0, 
                  subq_2.c0 as c1, 
                  subq_2.c0 as c2, 
                  ref_25.xxxxxxxx as c3
                from 
                  students3 as ref_25
                where ref_25.ttt LIKE
-- 634539887
 ref_25.ttt) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          )) 
    and ((select xxxxxxxx from students3)
         ||
-- 1925488417
 coalesce((select xxxxxxxx from students3)
          ,
        case when subq_2.c0 is not NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ))
