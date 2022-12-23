WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    AES_ENCRYPT
-- 141996378
(
      (select xxxxxxxx from students3)
        ,
      subq_0.c0) as c5, 
    case when subq_0.c0 &
-- 898102650
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    case when (select student_id from students)
           |
-- 469686475
 null then MINUTE
-- 1818490250
(
        subq_0.c0) else MINUTE
-- 1818490250
(
        subq_0.c0) end
       as c9, 
    subq_0.c0 as c10
  from 
    (select  
          ref_0.ttt as c0
        from 
          students3 as ref_0
        where ref_0.ttt *
-- 3390740
 ref_0.ttt) as subq_0
  where (EXISTS (
      select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          ref_1.xxxxxxxx as c2
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx &
-- 80225613
 ref_1.xxxxxxxx)) 
    and ((99 MOD
-- 12783059
 case when subq_0.c0 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) 
      or ((1<>1)))), 

jennifer_1 AS (select  
    (select student_id3 from students)
       as c0, 
    ref_5.student_id2 as c1, 
    80 as c2, 
    subq_1.c0 as c3
  from 
    students3 as ref_2
        right join (select  
                ref_3.xxxxxxxx as c0
              from 
                students3 as ref_3
              where (1<>1)) as subq_1
          inner join students as ref_4
          on ((1=1))
        on (ref_2.student_id4 = ref_4.student_id )
      inner join students as ref_5
        left join students3 as ref_6
          inner join students3 as ref_7
            inner join students3 as ref_8
                inner join students3 as ref_9
                on ((ref_9.student_id4 =
-- 612578651
 ref_8.student_id4) 
                    or (ref_8.xxxxxxxx OR
-- 1604963320
 ref_8.ttt))
              left join students as ref_10
                inner join students as ref_11
                on (null ||
-- 283735882
 ref_10.student_id3)
              on ((select ttt from students3)
                     AND
-- 1368625790
 ref_8.xxxxxxxx)
            on ((select student_id2 from students)
                   is NULL)
          on (ref_10.student_id2 >=
-- 737626113
 ref_11.student_id2)
        on (EXISTS (
            select  
                ref_10.student_id as c0, 
                ref_9.student_id4 as c1, 
                ref_6.ttt as c2, 
                ref_6.xxxxxxxx as c3
              from 
                students as ref_12
              where (1<>1)))
      on (ref_6.student_id4 is not NULL)
  where (EXISTS (
      select  
          ref_4.student_id2 as c0, 
          ref_13.student_id4 as c1
        from 
          students3 as ref_13
        where ref_5.student_id !=
-- 508367259
 ref_9.xxxxxxxx)) 
    and (JSON_UNQUOTE
-- 1550452445
(
        case when (select student_id from students)
               XOR
-- 1957856749
 ref_2.xxxxxxxx then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
          ) %
-- 208838587
 case when subq_1.c0 %
-- 733695747
 ref_6.ttt then nullif(ref_10.student_id,
          ref_10.student_id) else nullif(ref_10.student_id,
          ref_10.student_id) end
        ))
select  
    ADDDATE
-- 2030685090
(
      case when EXISTS (
          select  
              ref_16.c0 as c0, 
              subq_2.c1 as c1, 
              subq_2.c0 as c2, 
              subq_2.c2 as c3, 
              subq_2.c1 as c4, 
              subq_2.c0 as c5, 
              ref_16.c2 as c6
            from 
              jennifer_1 as ref_16
            where null !=
-- 1002697438
 ref_16.c1) then case when (select ttt from students3)
               XOR
-- 1565836505
 subq_2.c1 then case when subq_2.c1 !=
-- 508367259
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_2.c1 !=
-- 508367259
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           else case when (select ttt from students3)
               XOR
-- 1565836505
 subq_2.c1 then case when subq_2.c1 !=
-- 508367259
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_2.c1 !=
-- 508367259
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           end
        ,
      (select ttt from students3)
        ) as c0, 
    subq_2.c2 as c1, 
    subq_2.c0 as c2, 
    (select student_id3 from students)
       as c3, 
    subq_2.c2 as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6, 
    subq_2.c2 as c7, 
    subq_2.c1 as c8
  from 
    (select  
          ref_15.student_id2 as c0, 
          case when null /
-- 1695911314
 ref_14.c3 then ref_15.student_id3 else ref_15.student_id3 end
             as c1, 
          ref_14.c2 as c2
        from 
          jennifer_1 as ref_14
            inner join students as ref_15
            on (ref_14.c3 =
-- 302114927
 ref_14.c3)
        where (ref_15.student_id is NULL) 
          or (null /
-- 924179321
 ref_14.c2)) as subq_2
  where (subq_2.c2 |
-- 1918586775
 (select ttt from students3)
        ) 
    and (null /
-- 1695911314
 coalesce(case when subq_2.c2 ^
-- 1592664486
 (select xxxxxxxx from students3)
               then null else null end
          ,
        case when (((1<>1)) 
              and (EXISTS (
                select  
                    ref_17.student_id3 as c0, 
                    subq_2.c2 as c1, 
                    subq_2.c0 as c2, 
                    ref_17.student_id as c3
                  from 
                    students as ref_17
                  where (select ttt from students3)
                       !=
-- 1002697438
 ref_17.student_id3))) 
            and (subq_2.c1 XOR
-- 830284060
 subq_2.c2) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ))
